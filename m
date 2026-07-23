From: "leander-hass" <leander-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: 1.129.1 fails to build on aarch64-darwin (ripgrep path moved to node_modules.asar.unpacked)
Date: Thu, 23 Jul 2026 13:40:02 +0000
Message-ID: <543690.c5059086591@nixpkgs.nixlore.dev>
In-Reply-To: <543690@nixpkgs.nixlore.dev>
References: <543690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543690#issuecomment-5059086591
X-GitHub-Login: leander-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get the error, it seems as if now it is a permissions problem, as it correctly picks up the ripgrep darwin path:
```txt
error: Cannot build '/nix/store/xc1kqy1i6ms2ik7j3zq72rc0mf492vyw-vscode-1.129.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nii3kahq74f146gjnjsq6d2h1ygwqky4-vscode-1.129.1
       Last 7 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/nbn645v7637vz14s4z6vvm8vbz9r4qny-VSCode_1.129.1_darwin-arm64.zip
       > source root is Visual Studio Code.app
       > setting SOURCE_DATE_EPOCH to timestamp 1784305517 of file "Visual
       > Running phase: patchPhase
       > chmod: cannot access 'Contents/Resources/app/node_modules/@vscode/ripgrep-universal/bin/darwin-arm64/rg': No such file or directory
       For full logs, run:
         nix log /nix/store/xc1kqy1i6ms2ik7j3zq72rc0mf492vyw-vscode-1.129.1.drv
```
Full log:
```txt
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nbn645v7637vz14s4z6vvm8vbz9r4qny-VSCode_1.129.1_darwin-arm64.zip
source root is Visual Studio Code.app
setting SOURCE_DATE_EPOCH to timestamp 1784305517 of file "Visual
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
chmod: cannot access 'Contents/Resources/app/node_modules/@vscode/ripgrep-universal/bin/darwin-arm64/rg': No such file or directory
```
Should I open in a new issue?
