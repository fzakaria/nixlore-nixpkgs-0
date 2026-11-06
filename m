From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-drive-cli: relax bun version check
Date: Fri, 06 Nov 2026 21:40:38 +0000
Message-ID: <584165.patch.d518be4b7077@nixpkgs.nixlore.dev>
In-Reply-To: <584165@nixpkgs.nixlore.dev>
References: <584165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584165/commits/d518be4b707756e649340fd0f58fa900432fab54
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails with:

```
building /nix/store/qd7lcin8i05bhj6a2pzchxl8qfmqqij2-proton-drive-cli-0.9.0.drv...
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/ikdr2cvcx0a7zdrfxlaf9ks70lhgm0fc-source
source root is source/cli
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
$ bun ./scripts/build-cli.mjs
Bun 1.4.2 is required, but 1.4.4 is running (/nix/store/7py3q3rn0qbcyzwqk6mdbyd8r1m9x54r-bun-1.4.4/bin/bun).
Install Bun 1.4.2 (https://bun.com/docs/installation) and retry.
error: script "build" exited with code 1
error: Cannot build /nix/store/qd7lcin8i05bhj6a2pzchxl8qfmqqij2-proton-drive-cli-0.9.0.drv.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/km0ff0j5fbc6bzsl9fp8jkwi08ik4xjf-proton-drive-cli-0.9.0
       Last 13 log lines:
       > structuredAttrs is enabled
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ikdr2cvcx0a7zdrfxlaf9ks70lhgm0fc-source
       > source root is source/cli
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > $ bun ./scripts/build-cli.mjs
       > Bun 1.4.2 is required, but 1.4.4 is running (/nix/store/7py3q3rn0qbcyzwqk6mdbyd8r1m9x54r-bun-1.4.4/bin/bun).
       > Install Bun 1.4.2 (https://bun.com/docs/installation) and retry.
       > error: script "build" exited with code 1
       For full logs, run:
         nix log /nix/store/qd7lcin8i05bhj6a2pzchxl8qfmqqij2-proton-drive-cli-0.9.0.drv
```

Assisted-by: Antigravity (Gemini 4 Argon)
---
 pkgs/by-name/pr/proton-drive-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
index 11f1da221f22..75db975ec50c 100644
--- a/pkgs/by-name/pr/proton-drive-cli/package.nix
+++ b/pkgs/by-name/pr/proton-drive-cli/package.nix
@@ -39,10 +39,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # cli/tsconfig.json compiles the SDK packages from client/js and
   # incubating/account/js, which cannot see their dependencies in the isolated
   # node_modules. Use the copies in node_modules instead, like for crypto.
+  # Also relax the exact bun version check in package.json.
   postPatch = ''
     substituteInPlace tsconfig.json \
       --replace-fail '"../client/js/src' '"./node_modules/@protontech/drive-sdk/src' \
       --replace-fail '"../incubating/account/js/src' '"./node_modules/proton-drive-sdk-account/src'
+    substituteInPlace package.json \
+      --replace-fail '"bun": "' '"bun": ">='
   '';
 
   configurePhase = ''
