From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cld2: fix cmake build
Date: Tue, 07 Oct 2025 15:54:37 +0000
Message-ID: <449550.patch.2d9aa08541e3@nixpkgs.nixlore.dev>
In-Reply-To: <449550@nixpkgs.nixlore.dev>
References: <449550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449550/commits/2d9aa08541e32c0f3719af6244c376c5a2d51555
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cld2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/cld2/package.nix b/pkgs/by-name/cl/cld2/package.nix
index 0c9b5c6a0b37..34ec9fa45785 100644
--- a/pkgs/by-name/cl/cld2/package.nix
+++ b/pkgs/by-name/cl/cld2/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/CLD2Owners/cld2";
     description = "Compact Language Detector 2";
