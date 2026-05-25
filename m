From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkspiffs-presets: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 14:44:52 +0000
Message-ID: <524044.patch.4486008624f4@nixpkgs.nixlore.dev>
In-Reply-To: <524044@nixpkgs.nixlore.dev>
References: <524044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524044/commits/4486008624f4d7bba64d07db07312615bc8e497e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkspiffs/presets.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkspiffs/presets.nix b/pkgs/by-name/mk/mkspiffs/presets.nix
index 4bd747c06298..87bd4bb4cb4d 100644
--- a/pkgs/by-name/mk/mkspiffs/presets.nix
+++ b/pkgs/by-name/mk/mkspiffs/presets.nix
@@ -7,8 +7,10 @@ lib.mapAttrs
     name:
     { CPPFLAGS }:
     mkspiffs.overrideAttrs {
-      inherit CPPFLAGS;
-      BUILD_CONFIG_NAME = "-${name}";
+      env = {
+        CPPFLAGS = toString CPPFLAGS;
+        BUILD_CONFIG_NAME = "-${name}";
+      };
     }
   )
   {
