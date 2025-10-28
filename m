From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fancontrol-gui: fix build with cmake4
Date: Tue, 28 Oct 2025 11:43:46 +0000
Message-ID: <456431.patch.00baa7253444@nixpkgs.nixlore.dev>
In-Reply-To: <456431@nixpkgs.nixlore.dev>
References: <456431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456431/commits/00baa72534447c89e0224c83299c0f16ad62a683
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fancontrol-gui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fa/fancontrol-gui/package.nix b/pkgs/by-name/fa/fancontrol-gui/package.nix
index 300a29826289..cdf776561946 100644
--- a/pkgs/by-name/fa/fancontrol-gui/package.nix
+++ b/pkgs/by-name/fa/fancontrol-gui/package.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
     ./version.patch
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.2)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       package = fancontrol-gui;
