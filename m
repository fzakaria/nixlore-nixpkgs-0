From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog(6_1, 6_0): mark for removal using meta.problems
Date: Thu, 19 Mar 2026 06:59:53 +0000
Message-ID: <501237.patch.7cc9079a3b38@nixpkgs.nixlore.dev>
In-Reply-To: <501237@nixpkgs.nixlore.dev>
References: <501237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501237/commits/7cc9079a3b38ce0b68e0f82e8949255bdea1a5c5
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm
for more info
---
 pkgs/tools/misc/graylog/6.1.nix     | 1 +
 pkgs/tools/misc/graylog/graylog.nix | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/graylog/6.1.nix b/pkgs/tools/misc/graylog/6.1.nix
index 18384af3f714..f0256f6025cd 100644
--- a/pkgs/tools/misc/graylog/6.1.nix
+++ b/pkgs/tools/misc/graylog/6.1.nix
@@ -1,3 +1,4 @@
+# TODO: remove this version after 26.05
 { callPackage, lib, ... }:
 let
   buildGraylog = callPackage ./graylog.nix { };
diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 7a605a9693f5..b60a6d681801 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation rec {
     inherit license;
     inherit maintainers;
     mainProgram = "graylogctl";
+    # TODO: remove this after 26.05
+    problems = lib.optionalAttrs (lib.versions.majorMinor version <= "6.1") {
+      removal.message = "This package has been marked for removal in 26.11, Please consider upgrading to 7.0 or later to continue using this package after 26.11";
+    };
     platforms = lib.platforms.unix;
   };
 }
