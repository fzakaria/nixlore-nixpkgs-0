From: "wadsaek" <wadsaek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcoredbg: fix build with cmake 4
Date: Thu, 09 Oct 2025 11:44:23 +0000
Message-ID: <450254.patch.2e6ba6ec4509@nixpkgs.nixlore.dev>
In-Reply-To: <450254@nixpkgs.nixlore.dev>
References: <450254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450254/commits/2e6ba6ec4509645504c375f2ede9935d540405c6
X-GitHub-Login: wadsaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcoredbg/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
index fe5883c70264..4edb65220a0e 100644
--- a/pkgs/by-name/ne/netcoredbg/package.nix
+++ b/pkgs/by-name/ne/netcoredbg/package.nix
@@ -44,6 +44,15 @@ let
 
     hardeningDisable = [ "strictoverflow" ];
 
+    postPatch = ''
+      substituteInPlace CMakeLists.txt --replace-fail \
+        "cmake_minimum_required(VERSION 2.8.12.2)" \
+        "cmake_minimum_required(VERSION 3.10)"
+      substituteInPlace third_party/linenoise-ng/CMakeLists.txt --replace-fail \
+        "cmake_minimum_required(VERSION 2.6)" \
+        "cmake_minimum_required(VERSION 3.10)"
+    '';
+
     preConfigure = ''
       export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
     '';
