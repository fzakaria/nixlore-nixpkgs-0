From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uvcdynctrl: fix build with cmake4
Date: Mon, 20 Oct 2025 12:30:00 +0000
Message-ID: <453846.patch.f42008713304@nixpkgs.nixlore.dev>
In-Reply-To: <453846@nixpkgs.nixlore.dev>
References: <453846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453846/commits/f420087133046d2e2f30c0906cdae41a466c1595
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uvcdynctrl/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/uv/uvcdynctrl/package.nix b/pkgs/by-name/uv/uvcdynctrl/package.nix
index a369d9941bc9..33afb27143e7 100644
--- a/pkgs/by-name/uv/uvcdynctrl/package.nix
+++ b/pkgs/by-name/uv/uvcdynctrl/package.nix
@@ -39,6 +39,15 @@ stdenv.mkDerivation {
     done
   '';
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace libwebcam/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace uvcdynctrl/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   doInstallCheck = true;
 
   meta = with lib; {
