From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity: 1.11.3 -> 1.11.5
Date: Sun, 23 Nov 2025 16:33:04 +0000
Message-ID: <464198.c3568132741@nixpkgs.nixlore.dev>
In-Reply-To: <464198@nixpkgs.nixlore.dev>
References: <464198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464198#issuecomment-3568132741
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zaczero Because shell script lack type check and doc here.

https://github.com/user-attachments/assets/00b4f449-8089-4e7b-985e-245fa7528652

https://github.com/user-attachments/assets/85fe5fbb-c227-4538-83b3-dc310fceb9ae

If you use open the update script in antigravity, it will have a better experience.

If you want to remove type check, it will be more simple than use jq magic command
```js
#!/usr/bin/env -S nix shell .#cacert .#nodejs --command node
import * as fs from "node:fs";

let version = "";
let vscodeVersion = "";
async function getLatestInformation(targetSystem) {
  const latestInfo = await (await fetch(`https://antigravity-auto-updater-974169037036.us-central1.run.app/api/update/${targetSystem}/stable/latest`)).json();
  version = /\/antigravity\/stable\/([\d.]+)-[\d]+/.exec(latestInfo.url)?.[1] ?? "";
  vscodeVersion = latestInfo.productVersion;
  return {
    url: latestInfo.url,
    sha256: latestInfo.sha256,
  };
}
const sources = {
  "x86_64-linux": await getLatestInformation("linux-x64"),
  "aarch64-linux": await getLatestInformation("linux-arm64"),
  "x86_64-darwin": await getLatestInformation("darwin"),
  "aarch64-darwin": await getLatestInformation("darwin-arm64"),
};
const information = { version, vscodeVersion, sources };
fs.writeFileSync(import.meta.dirname + "/information.json", JSON.stringify(information, null, 2) + "\n", "utf-8");
console.log(`[update] Updating Antigravity complete, version: ${version}, vscodeVersion: ${vscodeVersion}`);
```
Only 23 line here
