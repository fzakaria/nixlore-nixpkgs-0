From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] rust-script: add missing dependency
Date: Tue, 09 Dec 2025 23:23:30 +0000
Message-ID: <469442.patch.62c8bad43859@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442/commits/62c8bad438591194bca2621be0bd91ab19240753
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rust-script` calls `Command::new("cargo")`.

Previously, the following command would fail:

```shell
$ nix-shell -p rust-script --run "rust-script -fe '1+2'"
error: No such file or directory (os error 2)
```

Add cargo to PATH so that this functions as expected.

Fixes: fornwall/rust-script#151
Related-to: fornwall/rust-script#55
---
 pkgs/by-name/ru/rust-script/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index 8b9209ad366c..735318d61908 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkgs,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,6 +18,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-kxnylNZ8FsaR2S1o/p7qtlaXsBLDNv2PsFye0rcf/+A=";
 
+  nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgramBinary $out/bin/rust-script \
+      --prefix PATH : ${lib.makeBinPath [ pkgs.cargo ]}
+  '';
+
   # tests require network access
   doCheck = false;
 
