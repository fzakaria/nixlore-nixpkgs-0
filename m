From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] tinysparql: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:34 +0000
Message-ID: <573073.patch.b075b95da9ba@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/b075b95da9ba0bea8d10b765b09ee42172cbfb0a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinysparql/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index aeeae95159df..7a28a60df832 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     glib
     wrapGAppsNoGuiHook
-    (python3.pythonOnBuildForHost.withPackages (p: [ p.pygobject3 ]))
+    (python3.withPackages (p: [ p.pygobject3 ]))
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
