From: "Faptimus420" <Faptimus420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode 1.144.0
Date: Wed, 11 Nov 2026 13:01:04 +0000
Message-ID: <584492.c6796513651@nixpkgs.nixlore.dev>
In-Reply-To: <584492@nixpkgs.nixlore.dev>
References: <584492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584492#issuecomment-6796513651
X-GitHub-Login: Faptimus420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm on unstable (like I usually am) and I don't have the problem. Has it gone now it's been a few days and the commit should be propagated to downstream stable branches? @yuannan 

The change has not propagated to stable yet. Overriding vscode to use unstable, or @mikegerber's suggestion above do work as workarounds, but the issue remains.

Relevant code in unstable branch (line 478):
```
ripgrepPath =
  if lib.versionAtLeast vscodeVersion "1.122.0" then
    "@vscode/ripgrep-universal/bin/${ripgrepSystem}/rg"
 else
    "@vscode/ripgrep/bin/rg";

vscodeRipgrep = "${nodeModulesPath}/${ripgrepPath}";
```
Relevant code in 26.05 stable (line 410):
```
vscodeRipgrep =
  if stdenv.hostPlatform.isDarwin then
    if lib.versionAtLeast vscodeVersion "1.94.0" then
      "Contents/Resources/app/node_modules/@vscode/ripgrep/bin/rg"
    else
      "Contents/Resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg"
  else
    "resources/app/node_modules/@vscode/ripgrep/bin/rg";
```
