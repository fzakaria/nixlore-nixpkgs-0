From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Sat, 14 Feb 2026 02:58:29 +0000
Message-ID: <486114.rc2806856008@nixpkgs.nixlore.dev>
In-Reply-To: <486114.rc2806725820@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.rc2806725820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2806856008
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sks/package.nix b/pkgs/by-name/sk/sks/package.nix

it seems to be somehow trying to use a non-static ocaml
but then the ocaml build fails because it can't find a `.so` file
very cursed

```diff
--- drvAttrs-before.nix  2026-02-14 03:51:26.685830015 +0100
+++ drvAttrs-after.nix   2026-02-14 03:52:05.187133681 +0100
@@ -5,8 +5,8 @@
   __structuredAttrs = false;
   args = [
     "-e"
-    /nix/store/40n5q29vr2g4flfbaskf273z4cginpd1-source/pkgs/stdenv/generic/source-stdenv.sh
-    /nix/store/40n5q29vr2g4flfbaskf273z4cginpd1-source/pkgs/stdenv/generic/default-builder.sh
+    /nix/store/1vkz7zvgv7l12z7ndbs0wj0aqnanyavf-source/pkgs/stdenv/generic/source-stdenv.sh
+    /nix/store/1vkz7zvgv7l12z7ndbs0wj0aqnanyavf-source/pkgs/stdenv/generic/default-builder.sh
   ];
   buildInputs = [ ];
   builder = "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash";
@@ -50,8 +50,8 @@
   ];
   name = "sks-static-x86_64-unknown-linux-musl-unstable-2021-02-04";
   nativeBuildInputs = [
-    "derivation /nix/store/r8if5qslijhf54s793c3z6cnjyf6lx5k-ocaml-static-x86_64-unknown-linux-musl-4.12.1.drv"
-    "derivation /nix/store/p6gwqzhzykgnabnxwm7sn2y2gp8zlcim-ocaml4.12.1-findlib-static-x86_64-unknown-linux-musl-1.9.8.drv"
+    "derivation /nix/store/qxl0xw5rh0mwpdf49g3pxcqvbgcg4szf-ocaml-4.12.1.drv"
+    "derivation /nix/store/6sp14vqiw451p6c2ickbbvqp0lbrbxkx-ocaml4.12.1-findlib-1.9.8.drv"
     "derivation /nix/store/h8m494smnpkz5kddkhyapdw8v1zhimd5-perl-5.42.0.drv"
   ];
   outputs = [
@@ -59,7 +59,7 @@
     "webSamples"
   ];
   patches = [
-    /nix/store/40n5q29vr2g4flfbaskf273z4cginpd1-source/pkgs/servers/sks/adapt-to-nixos.patch
+    /nix/store/1vkz7zvgv7l12z7ndbs0wj0aqnanyavf-source/pkgs/by-name/sk/sks/adapt-to-nixos.patch
   ];
   pname = "sks";
   postInstall = "cp -R sampleWeb $webSamples";
```
