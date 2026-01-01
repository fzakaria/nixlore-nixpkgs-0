From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tk-8_5: fix GCC 15 compatibility
Date: Thu, 01 Jan 2026 07:52:12 +0000
Message-ID: <475818.patch.221c47648e18@nixpkgs.nixlore.dev>
In-Reply-To: <475818@nixpkgs.nixlore.dev>
References: <475818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475818/commits/221c47648e18927a323e7de59f6728c71738dffe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 2b9b105f3e41..77b459ac56a9 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -89,6 +89,10 @@ tcl.mkTclDerivation {
 
   inherit tcl;
 
+  env = lib.optionalAttrs (lib.versionOlder tcl.version "8.6") {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   passthru = rec {
     inherit (tcl) release version;
     libPrefix = "tk${tcl.release}";
