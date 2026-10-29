From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] pywal16: fix build
Date: Thu, 29 Oct 2026 01:01:55 +0000
Message-ID: <580329.patch.7fdd479ad8ea@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/7fdd479ad8ea39dd243c315cb52e9145459bca91
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f03a7b7435fd70fa4e13f46378f0d2b5c3d0b4dc)
---
 pkgs/by-name/py/pywal16/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index c476be488dda..db135c7e95ad 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -44,7 +44,10 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath ([ imagemagick ] ++ lib.optional withColorz colorz)}"
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath ([ imagemagick ] ++ lib.optional withColorz colorz)}"
   ];
 
   postInstall = ''
