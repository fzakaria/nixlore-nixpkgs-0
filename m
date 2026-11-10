From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshx-server: fix build with system zstd
Date: Tue, 10 Nov 2026 20:32:02 +0000
Message-ID: <586374.patch.5ade950aad30@nixpkgs.nixlore.dev>
In-Reply-To: <586374@nixpkgs.nixlore.dev>
References: <586374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586374/commits/5ade950aad30f75bcbd660ed3b01657c6d5244e6
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sshx/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sshx/default.nix b/pkgs/tools/misc/sshx/default.nix
index d4f9d81751df..5508ca3a79ef 100644
--- a/pkgs/tools/misc/sshx/default.nix
+++ b/pkgs/tools/misc/sshx/default.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   protobuf,
   buildNpmPackage,
+  pkg-config,
+  zstd,
 }:
 let
   version = "0.4.1";
@@ -27,7 +29,12 @@ let
           cargoHash
           ;
 
-        nativeBuildInputs = [ protobuf ];
+        nativeBuildInputs = [
+          pkg-config
+          protobuf
+        ];
+
+        buildInputs = [ zstd ];
 
         cargoBuildFlags = [
           "--package"
