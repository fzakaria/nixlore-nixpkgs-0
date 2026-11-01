From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] journalist: drop
Date: Sun, 01 Nov 2026 17:41:31 +0000
Message-ID: <581851.patch.b1751e77867d@nixpkgs.nixlore.dev>
In-Reply-To: <581851@nixpkgs.nixlore.dev>
References: <581851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581851/commits/b1751e77867d551bd7b1de1f8c635c654115f47b
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/mrusme/journalist) for
this package was archived on 27 November 2025.
---
 pkgs/by-name/jo/journalist/package.nix | 34 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/jo/journalist/package.nix

diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
deleted file mode 100644
index 4857d336fbfa..000000000000
--- a/pkgs/by-name/jo/journalist/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "journalist";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "mrusme";
-    repo = "journalist";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-3MnkndG2c4P3oprIRbzj26oAutEmAgsUx8mjlaDLrkI=";
-  };
-
-  vendorHash = "sha256-2EJ96dhhU7FZxMkHOmQo79WCHu8U1AGgFf47FIuQdek=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/mrusme/journalist/journalistd.VERSION=${finalAttrs.version}"
-  ];
-
-  meta = {
-    description = "RSS aggregator";
-    homepage = "https://github.com/mrusme/journalist";
-    changelog = "https://github.com/mrusme/journalist/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ moraxyc ];
-    mainProgram = "journalist";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3f0877a2e6d7..457898ecdf79 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1323,6 +1323,7 @@ mapAliases {
   jitsi = throw "'jitsi' has been removed as it relies on gtk2 libraries"; # Added 2026-07-24
   jmtpfs = throw "'jmtpfs' has been removed, as it is unmaintained"; # Added 2026-06-06
   joplin = joplin-cli; # Added 2025-11-03
+  journalist = throw "'journalist' has been removed due to being archived upstream."; # Added 2026-11-01
   jp-zip-codes = throw "'jp-zip-codes' has been removed as there are no more packages that depend on it"; # Added 2026-06-14
   jpegrescan = throw "'jpegrescan' has been removed due to being archived upstream. Use mozjpeg instead."; # Added 2026-09-18
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
