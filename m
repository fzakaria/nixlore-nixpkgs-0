From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] goose-lang: drop
Date: Sat, 14 Nov 2026 01:42:57 +0000
Message-ID: <587931.patch.aadc04a20dde@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/aadc04a20dded5ac31b23574db52b517dd06d0b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-lang/package.nix | 33 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/go/goose-lang/package.nix

diff --git a/pkgs/by-name/go/goose-lang/package.nix b/pkgs/by-name/go/goose-lang/package.nix
deleted file mode 100644
index 6cbd650704b7..000000000000
--- a/pkgs/by-name/go/goose-lang/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "goose-lang";
-  version = "0.9.2";
-
-  src = fetchFromGitHub {
-    owner = "goose-lang";
-    repo = "goose";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-LAuWd/KeVdvPY45wL8g0MBTMrRCHcu/Ti3+IUvtcFUY=";
-  };
-
-  vendorHash = "sha256-URRsbRWcupgKajK96NZYudFAjolFYD5nf+QeSkUw28w=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Goose converts a small subset of Go to Coq";
-    homepage = "https://github.com/goose-lang/goose";
-    changelog = "https://github.com/goose-lang/goose/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ stepbrobd ];
-    mainProgram = "goose";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 299f77010625..85d5a2ca6a59 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1158,6 +1158,7 @@ mapAliases {
   goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
   goocanvas_1 = throw "'goocanvas_1' has been removed, as it relies on gtk2 libraries"; # Added 2026-08-11
   google-app-engine-go-sdk = throw "'google-app-engine-go-sdk' has been removed as it was replaced upstream and is now obsolete."; # Added 2026-10-22
+  goose-lang = throw "'goose-lang' has been removed as it was archived upstream"; # Added 2026-11-12
   gosmore = throw "'gosmore' has been removed as it was unmaintained and relied on gtk2"; # Added 2026-07-26
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
