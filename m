From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: mark as insecure due to accept eMudhra TLS certs
Date: Sun, 08 Nov 2026 03:34:49 +0000
Message-ID: <584819.patch.09dc60c2ded7@nixpkgs.nixlore.dev>
In-Reply-To: <584819@nixpkgs.nixlore.dev>
References: <584819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584819/commits/09dc60c2ded72179b3aa725d4d0978aec4dc5b93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36711343ba8bd4438f158d426e35c496838b6040)
---
 pkgs/by-name/qu/qutebrowser/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 7dbe642a22ff..775c0acc6a18 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -166,6 +166,9 @@ python3.pkgs.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     mainProgram = "qutebrowser";
     platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
+    knownVulnerabilities = [
+      "Still accepts eMudhra TLS certs."
+    ];
     maintainers = with lib.maintainers; [
       rnhmjoj
       dotlambda
