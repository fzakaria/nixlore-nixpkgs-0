From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] odoo17: fix longpoll server start
Date: Mon, 27 Apr 2026 11:08:50 +0000
Message-ID: <513980.patch.b23dd31994cd@nixpkgs.nixlore.dev>
In-Reply-To: <513980@nixpkgs.nixlore.dev>
References: <513980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513980/commits/b23dd31994cd91f783347c4d7b6b4a09cb64809f
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo17/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/od/odoo17/package.nix b/pkgs/by-name/od/odoo17/package.nix
index 74358118c520..8befd6786dbc 100644
--- a/pkgs/by-name/od/odoo17/package.nix
+++ b/pkgs/by-name/od/odoo17/package.nix
@@ -55,6 +55,13 @@ python.pkgs.buildPythonApplication rec {
     }"
   ];
 
+  postPatch = ''
+    # hardcode the location of the unwrapped python scrip, otherwise the websocket
+    # server (called longpoll in codebase) will fail to start.
+    substituteInPlace odoo/service/server.py \
+      --replace-fail 'sys.argv[0]' "'${placeholder "out"}/bin/.odoo-wrapped'"
+  '';
+
   build-system = with python.pkgs; [
     setuptools
   ];
