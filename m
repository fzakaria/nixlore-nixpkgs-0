From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed: drop
Date: Fri, 04 Sep 2026 08:03:08 +0000
Message-ID: <559780.patch.5429483633b8@nixpkgs.nixlore.dev>
In-Reply-To: <559780@nixpkgs.nixlore.dev>
References: <559780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559780/commits/5429483633b836cb33160486069941c03ba59afd
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced it with super: https://github.com/brimdata/zed-archive
---
 pkgs/by-name/ze/zed/package.nix | 50 ---------------------------------
 pkgs/top-level/aliases.nix      |  3 +-
 2 files changed, 2 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zed/package.nix

diff --git a/pkgs/by-name/ze/zed/package.nix b/pkgs/by-name/ze/zed/package.nix
deleted file mode 100644
index 42e59a4d4800..000000000000
--- a/pkgs/by-name/ze/zed/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  testers,
-  zed,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "zed";
-  version = "1.18.0";
-
-  src = fetchFromGitHub {
-    owner = "brimdata";
-    repo = "zed-archive";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-NCoeTeOkxkCsj/nRBhMJeEshFuwozOXNJvgp8vyCQDk=";
-  };
-
-  vendorHash = "sha256-E9CXS3BQAglJV36BPgwhkb9SswxAj/yBcGqJ+XXwTmE=";
-
-  subPackages = [
-    "cmd/zed"
-    "cmd/zq"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/brimdata/zed/cli.version=${finalAttrs.version}"
-  ];
-
-  passthru.tests = {
-    zed-version = testers.testVersion {
-      package = zed;
-    };
-    zq-version = testers.testVersion {
-      package = zed;
-      command = "zq --version";
-    };
-  };
-
-  meta = {
-    description = "Novel data lake based on super-structured data";
-    homepage = "https://zed.brimdata.io";
-    changelog = "https://github.com/brimdata/zed/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cf65aa5c34..59a68183e02a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3064,6 +3064,7 @@ mapAliases {
   zdoom = throw "'zdoom' has been removed as it was broken and unmaintained upstream. Consider using UZDoom instead."; # Added 2026-04-04
   zeal-qt5 = warnAlias "'zeal-qt5' has been removed from nixpkgs. Please use 'zeal' instead" zeal; # Added 2025-08-31
   zeal-qt6 = warnAlias "'zeal-qt6' has been renamed to 'zeal'" zeal; # Added 2025-08-31
+  zed = throw "'zed' has been removed. Use 'super' instead."; # Added 2026-09-04
   zeroadPackages.zeroad = throw "'zeroadPackages.zeroad' has been renamed to/replaced by 'zeroad'"; # Converted to throw 2025-10-27
   zeroadPackages.zeroad-data = throw "'zeroadPackages.zeroad-data' has been renamed to/replaced by 'zeroad-data'"; # Converted to throw 2025-10-27
   zeroadPackages.zeroad-unwrapped = throw "'zeroadPackages.zeroad-unwrapped' has been renamed to/replaced by 'zeroad-unwrapped'"; # Converted to throw 2025-10-27
@@ -3083,7 +3084,7 @@ mapAliases {
   zotero-beta = throw "'zotero-beta' has been removed. Use 'zotero' instead."; # Added 2026-03-05
   zotero_7 = throw "'zotero_7' has been renamed to/replaced by 'zotero'"; # Added 2025-12-09
   zotify = throw "zotify has been removed due to lack of upstream maintenance"; # Added 2025-09-26
-  zq = throw "zq has been replaced by zed"; # Converted to throw 2025-10-26
+  zq = throw "zq has been replaced by super"; # Converted to throw 2025-10-26
   zscroll = throw "zscroll has been removed due to lack of maintenance."; # Added 2026-05-29
   zsh-git-prompt = throw "zsh-git-prompt was removed as it is unmaintained upstream"; # Added 2025-08-28
   zuki-themes = throw "'zuki-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
