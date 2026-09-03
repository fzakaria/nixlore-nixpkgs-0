From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gohai: drop
Date: Thu, 03 Sep 2026 06:40:17 +0000
Message-ID: <559397.patch.f8f73526666e@nixpkgs.nixlore.dev>
In-Reply-To: <559397@nixpkgs.nixlore.dev>
References: <559397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559397/commits/f8f73526666e59801a8b29bbbbb94831e2b53259
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/DataDog/gohai
---
 pkgs/by-name/go/gohai/package.nix | 39 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/go/gohai/package.nix

diff --git a/pkgs/by-name/go/gohai/package.nix b/pkgs/by-name/go/gohai/package.nix
deleted file mode 100644
index c8b2e18af574..000000000000
--- a/pkgs/by-name/go/gohai/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule {
-  pname = "gohai";
-  version = "0-unstable-2022-04-12";
-
-  src = fetchFromGitHub {
-    owner = "DataDog";
-    repo = "gohai";
-    rev = "c614f513e87f04d3d19b2d4ae853cc5703f3a9bc";
-    sha256 = "sha256-vdzGGTg9SHYS0OQUn3VvrQGpKxzqxBRXDKOm0c7FvYY=";
-  };
-
-  vendorHash = "sha256-aN1fwGbBm45e6qdRu+4wnv2ZI7SOsIPONB4vF9o2vlI=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "System information collector";
-    homepage = "https://github.com/DataDog/gohai";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tazjin ];
-    longDescription = ''
-      Gohai is a tool which collects an inventory of system
-      information. It is used by the Datadog agent to provide detailed
-      system metrics.
-    '';
-    mainProgram = "gohai";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..99a551463b89 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1049,6 +1049,7 @@ mapAliases {
   godot_4-export-templates = throw "'godot_4-export-templates' has been renamed to/replaced by 'godot_4-export-templates-bin'"; # Converted to throw 2025-10-27
   godot_4_3-export-templates = throw "'godot_4_3-export-templates' has been renamed to/replaced by 'godot_4_3-export-templates-bin'"; # Converted to throw 2025-10-27
   godot_4_4-export-templates = throw "'godot_4_4-export-templates' has been renamed to/replaced by 'godot_4_4-export-templates-bin'"; # Converted to throw 2025-10-27
+  gohai = throw "'gohai' has been removed because upstream archived the project in November 2023."; # Added 2026-09-02
   goldendict = throw "'goldendict' has been removed as upstream goldendict/goldendict is unmaintained and depends on deprecated qtwebkit; use the actively-developed Qt6 fork 'goldendict-ng' instead"; # Added 2026-04-26
   goldwarden = throw "'goldwarden' has been removed, as it no longer works with new Bitwarden versions and is abandoned upstream"; # Added 2025-09-16
   goocanvas2 = warnAlias "'goocanvas2' has been renamed to goocanvas_2" goocanvas_2; # Added 2026-01-17
