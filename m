From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sun, 31 May 2026 14:48:55 +0000
Message-ID: <487711.c4587055074@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4587055074
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the issue above I came up with a very interesting solution that involves running some JS before running the main app logic.

You would have to use it like this:
```
  makeWrapper "@electron_exe@" "$wrapperPath" \
    --add-flag "@shim_js@" \
    --set ELECTRON_SHIM_APP_PATH "$pathToWrap" \
    --set ELECTRON_SHIM_WRAPPER_PATH "$wrapperPath" \
    "${electronWrapperArgsArray[@]}"
```

And `electron-shim.js` is contains this:
```js
const { app } = require("electron");

const getEnvOrExit = (v) => {
  const res = process.env[v];
  if (!res) {
    console.error(`${v} is not set, exiting...`);
    app.exit();
  }
  return res;
};

const appPath = getEnvOrExit("ELECTRON_SHIM_APP_PATH");
const wrapperPath = getEnvOrExit("ELECTRON_SHIM_WRAPPER_PATH");

// ["path/to/electron", "path/to/electron-shim.js", "first-arg", "second-arg", ...]
console.log("process.argv : ", JSON.stringify(process.argv));

process.argv[0] = wrapperPath;

if (!process.argv[1].endsWith("electron-shim.js")) {
  console.error("argv[1] was not electron-shim.js, exiting...");
  app.exit();
}
process.argv.splice(1, 1);

// ["path/to/wrapper", "first-arg", "second-arg", ...]
console.log("process.argv : ", JSON.stringify(process.argv));

app.setPath("exe", wrapperPath); // This also makes app.isPackaged give true as a result

console.log('app.getPath("exe") : ', app.getPath("exe"));
console.log("app.isPackaged : ", app.isPackaged);

// we should probably keep it as-is because then we don't have to copy/symlink all the assets into the app output
// app.setPath("assets", assetsPath);

console.log('app.getPath("assets") : ', app.getPath("assets"));

// The value of process.resourcesPath is calculated via `app.getPath("assets") + "/resources"`
// However, it is read only once, before the shim actually runs, making it non-overridable.
// This means that process.resourcesPath has to be patched manually in each file using it
console.log("process.resourcesPath : ", process.resourcesPath);

// Load the actual electron app
require(appPath);
```

This solves the issue of argv and also the issue of `app.getPath("exe")` returning the wrong path.
Since `isPackaged` is calculated from `app.getPath("exe")` being `"electron"` or not, that is also handled automatically.

---

I'm just throwing around ideas. This would need even more testing, if implemented.
But it reduces the problem mostly to just `process.resourcesPath` being wrong.
