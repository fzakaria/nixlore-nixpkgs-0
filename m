From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qutebrowser: mark as insecure due to accept eMudhra TLS certs"
Date: Sat, 14 Nov 2026 21:37:06 +0000
Message-ID: <588364.patch.533d534078b4@nixpkgs.nixlore.dev>
In-Reply-To: <588364@nixpkgs.nixlore.dev>
References: <588364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588364/commits/533d534078b477d3550017ac9a63105079cb6644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 36711343ba8bd4438f158d426e35c496838b6040 because
qt6.qtwebengine was updated to 6.140.0, which fixes the issue.
---
 pkgs/by-name/qu/qutebrowser/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 4a4320a1b7c5..eef51c059173 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -162,9 +162,6 @@ python3.pkgs.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     mainProgram = "qutebrowser";
     platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
-    knownVulnerabilities = [
-      "Still accepts eMudhra TLS certs."
-    ];
     maintainers = with lib.maintainers; [
       rnhmjoj
       dotlambda
