From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] immich-machine-learning: disable updateScript, immich's updates it
Date: Tue, 10 Nov 2026 03:33:43 +0000
Message-ID: <585891.patch.65a3f8eb752a@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/65a3f8eb752a49467570220cc99c58ce962ad367
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 9b1e29fff117..21546dc53d40 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -90,6 +90,9 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   passthru = {
+    # version and src come from immich, whose updateScript updates both
+    updateScript = null;
+
     tests = {
       inherit (nixosTests) immich;
     };
