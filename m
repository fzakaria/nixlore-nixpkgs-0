From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toluapp: fix build with cmake4
Date: Tue, 07 Oct 2025 08:11:13 +0000
Message-ID: <449405.patch.de50903ce0f7@nixpkgs.nixlore.dev>
In-Reply-To: <449405@nixpkgs.nixlore.dev>
References: <449405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449405/commits/de50903ce0f7ec2eb970294b70cd8c0e69614fbd
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/toluapp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/toluapp/default.nix b/pkgs/development/tools/toluapp/default.nix
index fbe1416808f7..ec3b6ac69218 100644
--- a/pkgs/development/tools/toluapp/default.nix
+++ b/pkgs/development/tools/toluapp/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ lua ];
 
+  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
+
   patches = [
     ./environ-and-linux-is-kinda-posix.patch
     ./headers.patch
