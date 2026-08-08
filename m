From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.18 -> 0.12.1
Date: Sat, 08 Aug 2026 10:04:50 +0000
Message-ID: <550339.rc3740468787@nixpkgs.nixlore.dev>
In-Reply-To: <550339.patch.c73737246ed9@nixpkgs.nixlore.dev>
References: <550339@nixpkgs.nixlore.dev> <550339.patch.c73737246ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550339#discussion_r3740468787
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix

You also need to add the following snippet for the build to work:

```patch
  postPatch = ''
    substituteInPlace src-tauri/tauri.conf.json \
+     --replace-fail \
+       '"beforeBuildCommand": "pnpm build && pnpm upload-sourcemaps"' \
+       '"beforeBuildCommand": "pnpm build"' \
      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \
      --replace-fail '"Readest"' '"readest"'
```

We don't need to `upload-sourcemaps`.
