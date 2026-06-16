From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] szurubooru: 2.5-unstable-2025-07-19 -> 2.5-unstable-2026-07-25
Date: Tue, 16 Jun 2026 18:25:36 +0000
Message-ID: <532402.patch.a0a29c9ac6af@nixpkgs.nixlore.dev>
In-Reply-To: <532402@nixpkgs.nixlore.dev>
References: <532402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532402/commits/a0a29c9ac6af64eac20d0fd79a2f56acf16b9815
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/szurubooru/server.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index 9eee0883c0f9..9037b3e66e74 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -15,8 +15,8 @@ python3.pkgs.buildPythonApplication {
 
   src = "${src}/server";
 
-  nativeBuildInputs = with python3.pkgs; [ setuptools ];
-  propagatedBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [ setuptools ];
+  dependencies = with python3.pkgs; [
     certifi
     coloredlogs
     legacy-cgi
@@ -50,6 +50,7 @@ python3.pkgs.buildPythonApplication {
       szurubooru.server
     ];
   });
+
   # Waitress is used to run the serer.
   passthru.waitress = python3.pkgs.waitress.overrideAttrs (old: {
     propagatedBuildInputs = old.propagatedBuildInputs ++ [
