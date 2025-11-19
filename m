From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Wed, 19 Nov 2025 00:24:20 +0000
Message-ID: <462254.c3550016737@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3550016737
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swt builds on my machine after updating hash. I don't have x86-64 darwin
```
❯ nix build .#swt
warning: Git tree '/Users/user/Documents/nixpkgs' is dirty
user in Mac in nixpkgs on  swt took 23s
❯ git diff
```
```diff
diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index 2a07c5e7967e..47180ca24286 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     x86_64-darwin.platform = "cocoa-macosx-x86_64";
     x86_64-darwin.hash = "sha256-B2eqUvXXRDW8wRswhtpgP1sMyBHAaS9gvrj13jlwup8=";
     aarch64-darwin.platform = "cocoa-macosx-aarch64";
-    aarch64-darwin.hash = "sha256-B2eqUvXXRDW8wRswhtpgP1sMyBHAaS9gvrj13jlwup8=";
+    aarch64-darwin.hash = "sha256-E5tHr46LPKnh9ELYduPdM3Bx6NRCnAnLRQ2tSKvrv1E=";
   };
   passthru.srcMetadata =
     finalAttrs.passthru.srcMetadataByPlatform.${stdenv.hostPlatform.system} or null;
user in Mac in nixpkgs on  swt
```
```
❯ git log|head
commit 0b540df62a889a154dced0ae7bbc8178a061a38e
Author: Doron Behar <doron.behar@gmail.com>
Date:   Tue Nov 4 11:39:37 2025 +0200

    swt: add darwin support

    Co-Authored-By: Mio <mio@mio19.uk>

commit 3f4d46231c75d69267cc18639a6ed425c0d7cb06
Author: Doron Behar <doron.behar@gmail.com>
```
