From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seafile-client: disable qtwebengine
Date: Sun, 07 Sep 2025 10:56:53 +0000
Message-ID: <440878.patch.7e3e51ff8154@nixpkgs.nixlore.dev>
In-Reply-To: <440878@nixpkgs.nixlore.dev>
References: <440878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440878/commits/7e3e51ff8154a1d323b68c680b4166548ed88ed3
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to #435067

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/networking/seafile-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
index 605503eeb074..67adda391cc1 100644
--- a/pkgs/applications/networking/seafile-client/default.nix
+++ b/pkgs/applications/networking/seafile-client/default.nix
@@ -9,7 +9,7 @@
   seafile-shared,
   jansson,
   libsearpc,
-  withShibboleth ? true,
+  withShibboleth ? false, # qtwebengine vulnerable, so disabled by default
   qtwebengine,
   wrapQtAppsHook,
 }:
