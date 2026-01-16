From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archiver: drop
Date: Fri, 16 Jan 2026 04:16:41 +0000
Message-ID: <480586.patch.fe2b0a3f8489@nixpkgs.nixlore.dev>
In-Reply-To: <480586@nixpkgs.nixlore.dev>
References: <480586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480586/commits/fe2b0a3f84890cd476c013b5978d6f5994b75842
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

archived upstream
---
 pkgs/by-name/ar/archiver/package.nix | 41 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/ar/archiver/package.nix

diff --git a/pkgs/by-name/ar/archiver/package.nix b/pkgs/by-name/ar/archiver/package.nix
deleted file mode 100644
index 62f06dce4d8c..000000000000
--- a/pkgs/by-name/ar/archiver/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildGoModule rec {
-  pname = "archiver";
-  version = "3.5.1";
-
-  src = fetchFromGitHub {
-    owner = "mholt";
-    repo = "archiver";
-    tag = "v${version}";
-    hash = "sha256-l9exOq8QF3WSQ/+WQr0NfPeRQ/R6VQwfT+YS76BBwd8=";
-  };
-
-  vendorHash = "sha256-sTzjTKQ9m5BicDk6M1wR1EU+o9+87DbHCyGoF35Jm/g=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.commit=${src.rev}"
-    "-X main.date=unknown"
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Easily create & extract archives, and compress & decompress files of various formats";
-    homepage = "https://github.com/mholt/archiver";
-    mainProgram = "arc";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kalbasit ];
-    knownVulnerabilities = [
-      "CVE-2024-0406"
-      "Package is unmaintained upstream"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3f6a458d8389..23f7940555da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -310,6 +310,7 @@ mapAliases {
   archi = throw "'archi' has been removed, since its upstream maintainers do not want it packaged"; # Added 2025-11-18
   archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
   archivebox = throw "archivebox has been removed, since the packaged version was stuck on django 3."; # Added 2025-08-01
+  archiver = throw "archiver has been removed, as it has been unmaintained upstream since November 2024"; # Added 2026-01-15
   ardour_7 = throw "ardour_7 has been removed because it relies on gtk2, please use ardour instead."; # Added 2025-10-04
   argo = throw "'argo' has been renamed to/replaced by 'argo-workflows'"; # Converted to throw 2025-10-27
   aria = throw "'aria' has been renamed to/replaced by 'aria2'"; # Converted to throw 2025-10-27
