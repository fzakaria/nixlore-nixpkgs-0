From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpredict-unstable: drop
Date: Wed, 29 Apr 2026 13:37:20 +0000
Message-ID: <514736.patch.d54c7bdcdfba@nixpkgs.nixlore.dev>
In-Reply-To: <514736@nixpkgs.nixlore.dev>
References: <514736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514736/commits/d54c7bdcdfba0be8c902fc87646f386f797b1f94
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict-unstable/package.nix | 25 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/gp/gpredict-unstable/package.nix

diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
deleted file mode 100644
index c5aee98340e0..000000000000
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  goocanvas_3,
-  nix-update-script,
-  gpredict,
-}:
-
-(gpredict.override {
-  goocanvas_2 = goocanvas_3;
-}).overrideAttrs
-  (finalAttrs: {
-    version = "2.2.1-unstable-2025-09-20";
-
-    src = fetchFromGitHub {
-      owner = "csete";
-      repo = "gpredict";
-      rev = "34af48e6bfd9647559abb1df4907a65d064fc870";
-      hash = "sha256-G4bS7w/USIzYOa+aYv3YQCbUQolV22Z/7+71GHHSUpk=";
-    };
-
-    patches = [ ];
-
-    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-  })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e44b206eb363..6ca5d6cc2bfc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -897,6 +897,7 @@ mapAliases {
   goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
+  gpredict-unstable = throw "'gpredict-unstable' has been removed, as it was behind 'gpredict'"; # Added 2026-04-29
   gpt-box = throw "'gpt-box' has been removed, as it is unmaintained"; # Added 2026-01-25
   gpxsee-qt5 = throw "gpxsee-qt5 was removed, use gpxsee instead"; # Added 2025-09-09
   gpxsee-qt6 = gpxsee; # Added 2025-09-09
