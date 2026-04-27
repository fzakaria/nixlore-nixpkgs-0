From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] odoo19: fix longpoll server start
Date: Mon, 27 Apr 2026 11:08:52 +0000
Message-ID: <513980.patch.d6f5f08713af@nixpkgs.nixlore.dev>
In-Reply-To: <513980@nixpkgs.nixlore.dev>
References: <513980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513980/commits/d6f5f08713afd5c20bd120c2288e78f27913bd70
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo19/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/od/odoo19/package.nix b/pkgs/by-name/od/odoo19/package.nix
index c6a9f9c110e6..862a47b0bbc0 100644
--- a/pkgs/by-name/od/odoo19/package.nix
+++ b/pkgs/by-name/od/odoo19/package.nix
@@ -26,6 +26,13 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-JsbJ39zPZm4eyRTXkvdCMHwYaA08yUxZXcLglRn3kWs="; # odoo
   };
 
+  postPatch = ''
+    # hardcode the location of the unwrapped python scrip, otherwise the websocket
+    # server (called longpoll in codebase) will fail to start.
+    substituteInPlace odoo/service/server.py \
+      --replace-fail 'sys.argv[0]' "'${placeholder "out"}/bin/.odoo-wrapped'"
+  '';
+
   makeWrapperArgs = [
     "--prefix PATH : ${
       lib.makeBinPath [
