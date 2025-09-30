From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-language-server: add arduino-cli and clangd
Date: Tue, 30 Sep 2025 19:49:25 +0000
Message-ID: <447566.patch.b5bc64d49c10@nixpkgs.nixlore.dev>
In-Reply-To: <447566@nixpkgs.nixlore.dev>
References: <447566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447566/commits/b5bc64d49c10e090fb81b18e2c571bbec691caae
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ar/arduino-language-server/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ar/arduino-language-server/package.nix b/pkgs/by-name/ar/arduino-language-server/package.nix
index 8d9632bfd289..55786cd30963 100644
--- a/pkgs/by-name/ar/arduino-language-server/package.nix
+++ b/pkgs/by-name/ar/arduino-language-server/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  makeWrapper,
+  arduino-cli,
+  clang-tools,
 }:
 
 buildGoModule rec {
@@ -16,6 +19,8 @@ buildGoModule rec {
     hash = "sha256-twTbJ5SFbL4AIX+ffB0LdOYXUxh4SzmZguJSRdEo1lQ=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   subPackages = [ "." ];
 
   vendorHash = "sha256-wXArVPzYmuiivx+8M86rrvfKsvCMtkN3WgXQByr5fC4=";
@@ -32,6 +37,15 @@ buildGoModule rec {
     "-extldflags '-static'"
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/arduino-language-server --prefix PATH : ${
+      lib.makeBinPath [
+        arduino-cli
+        clang-tools
+      ]
+    }
+  '';
+
   meta = {
     description = "Arduino Language Server based on Clangd to Arduino code autocompletion";
     mainProgram = "arduino-language-server";
