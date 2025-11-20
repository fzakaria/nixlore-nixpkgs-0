From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: switch to wrapped by default
Date: Thu, 20 Nov 2025 15:37:18 +0000
Message-ID: <461050.c3558712851@nixpkgs.nixlore.dev>
In-Reply-To: <461050@nixpkgs.nixlore.dev>
References: <461050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461050#issuecomment-3558712851
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like
```diff
diff --git i/pkgs/stdenv/adapters.nix w/pkgs/stdenv/adapters.nix
index 5878cbb81a5a..0dae440db1a8 100644
--- i/pkgs/stdenv/adapters.nix
+++ w/pkgs/stdenv/adapters.nix
@@ -310,9 +310,12 @@ rec {
       let
         bintools = stdenv.cc.bintools.override {
           extraBuildCommands = ''
-            wrap ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
+            pushd $out/bin
+            ln -s ${pkgs.buildPackages.mold}/bin/ld.mold ${stdenv.cc.bintools.targetPrefix}ld.mold
+          '' + lib.optionalString (stdenv.cc.bintools.targetPrefix != "") ''
+            ln -s ${stdenv.cc.bintools.targetPrefix}ld.mold ld.mold
+          '' + ''
+            popd
           '';
         };
       in
```
I didn't convert the `ld` adaptation, as we don't have any gcc versions <12 anymore.
