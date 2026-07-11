From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calibre-web: relax python deps
Date: Sat, 11 Jul 2026 08:58:08 +0000
Message-ID: <540681.patch.f1bed4e0d2d0@nixpkgs.nixlore.dev>
In-Reply-To: <540681@nixpkgs.nixlore.dev>
References: <540681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540681/commits/f1bed4e0d2d0836d0081668724edba0c5d332fe0
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upper bounds on those dependency versions break the build as of now.
---
 pkgs/by-name/ca/calibre-web/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 4f67ba476f80..e857a3ccb0db 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -127,6 +127,8 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "apscheduler"
     "bleach"
+    "certifi"
+    "chardet"
     "cryptography"
     "flask"
     "flask-limiter"
