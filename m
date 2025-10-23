From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-plugins: add missing include
Date: Thu, 23 Oct 2025 22:03:02 +0000
Message-ID: <455042.patch.ae5085292203@nixpkgs.nixlore.dev>
In-Reply-To: <455042@nixpkgs.nixlore.dev>
References: <455042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455042/commits/ae508529220343021c754aa3c47c0b7d5fd4e424
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/shlevy/nix-plugins/pull/23

Signed-off-by: dmfrpro <dmfr2021y@gmail.com>
---
 pkgs/by-name/ni/nix-plugins/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
index 9a1215c4185f..0265217d54b4 100644
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ b/pkgs/by-name/ni/nix-plugins/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nixVersions,
   nixComponents ? nixVersions.nixComponents_2_30,
   cmake,
@@ -11,7 +12,7 @@
 
 stdenv.mkDerivation rec {
   pname = "nix-plugins";
-  version = "16.0.0";
+  version = "16.0.0-patched";
 
   src = fetchFromGitHub {
     owner = "shlevy";
@@ -20,6 +21,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-yofHs1IyAkyMqrWlLkmnX+CmH+qsvlhKN1YZM4nRf1M=";
   };
 
+  patches = [
+    # https://github.com/shlevy/nix-plugins/pull/23
+    (fetchpatch2 {
+      name = "fix-build-nix-2.32.1.patch";
+      url = "https://github.com/shlevy/nix-plugins/commit/e0115e16b3835e99b7aa4ced15746159e79a1be6.patch";
+      hash = "sha256-E6QISZ8k8xKNzWqIeaOzxJN0DQvkMSQul9MJBdxwymk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
