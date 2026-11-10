From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.waitress-django: disable updateScript, src is local
Date: Tue, 10 Nov 2026 03:33:51 +0000
Message-ID: <585891.patch.6f2c8dcaa04a@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/6f2c8dcaa04a5e4c1fa0d8e9dfbcf0f75e9b57c5
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/waitress-django/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index 9dd47056135f..5c12420a1535 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -22,6 +22,9 @@ buildPythonPackage {
 
   doCheck = false;
 
+  # src is local
+  passthru.updateScript = null;
+
   meta = {
     description = "Waitress WSGI server serving django";
     mainProgram = "waitress-serve-django";
