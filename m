From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] bolt: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:15 +0000
Message-ID: <573073.patch.90b9a7dacd71@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/90b9a7dacd710680be45879203fea257e42302c8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bolt/package.nix b/pkgs/by-name/bo/bolt/package.nix
index 5e797064e2a3..79dcccbc117f 100644
--- a/pkgs/by-name/bo/bolt/package.nix
+++ b/pkgs/by-name/bo/bolt/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     gobject-introspection
     umockdev
-    (python3.pythonOnBuildForHost.withPackages (p: [
+    (python3.withPackages (p: [
       p.pygobject3
       p.dbus-python
       p.python-dbusmock
