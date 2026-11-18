From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "qutebrowser: mark as insecure due to accept eMudhra TLS certs"
Date: Wed, 18 Nov 2026 07:26:38 +0000
Message-ID: <589789.patch.1011939446ee@nixpkgs.nixlore.dev>
In-Reply-To: <589789@nixpkgs.nixlore.dev>
References: <589789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589789/commits/1011939446ee5bf0cde53d541add085aec9b8eac
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 36711343ba8bd4438f158d426e35c496838b6040 because
qt6.qtwebengine was updated to 6.140.0, which fixes the issue.

(cherry picked from commit 533d534078b477d3550017ac9a63105079cb6644)
---
 pkgs/by-name/qu/qutebrowser/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 775c0acc6a18..7dbe642a22ff 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -166,9 +166,6 @@ python3.pkgs.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     mainProgram = "qutebrowser";
     platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
-    knownVulnerabilities = [
-      "Still accepts eMudhra TLS certs."
-    ];
     maintainers = with lib.maintainers; [
       rnhmjoj
       dotlambda
