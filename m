From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.vts: build dynamic
Date: Sun, 27 Sep 2026 21:41:42 +0000
Message-ID: <567665.patch.70b83bc1c9ed@nixpkgs.nixlore.dev>
In-Reply-To: <567665@nixpkgs.nixlore.dev>
References: <567665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567665/commits/70b83bc1c9ed8646ceb27ff4b5dc624f1fca4b4e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/vts/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/vts/package.nix b/pkgs/servers/http/nginx/modules/vts/package.nix
index 44eaf415eee1..976141c566c8 100644
--- a/pkgs/servers/http/nginx/modules/vts/package.nix
+++ b/pkgs/servers/http/nginx/modules/vts/package.nix
@@ -15,6 +15,10 @@ mkNginxPlugin (finalAttrs: {
     hash = "sha256-5Cwjy3vrhyBohsroSB43qMvxZjIJtP/QHSK5QWnplzw=";
   };
 
+  passthru = {
+    dynamic = true;
+  };
+
   meta = {
     description = "Virtual host traffic status module";
     homepage = "https://github.com/vozlt/nginx-module-vts";
