From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: fix build for aarch32
Date: Tue, 24 Mar 2026 19:15:01 +0000
Message-ID: <503124.patch.01954f70fd26@nixpkgs.nixlore.dev>
In-Reply-To: <503124@nixpkgs.nixlore.dev>
References: <503124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503124/commits/01954f70fd26df6ff5a9bf1a4dde8fbf4739af5b
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 5f7e98ae0ead..01bb3287dfe2 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -244,6 +244,11 @@ clangStdenv.mkDerivation (finalAttrs: {
       "-DENABLE_JOURNALD_LOG=OFF"
     ];
 
+  env = lib.optionalAttrs clangStdenv.hostPlatform.isAarch32 {
+    NIX_CFLAGS_COMPILE = "-fno-integrated-as";
+    NIX_LDFLAGS = "-latomic";
+  };
+
   postPatch = ''
     patchShebangs .
   '';
