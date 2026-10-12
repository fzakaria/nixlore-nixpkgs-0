From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/48] gexiv2_0_10: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:19 +0000
Message-ID: <573073.patch.955d895869b3@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/955d895869b34a5f9ec887f55fbc320115b2e551
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gexiv2_0_10/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gexiv2_0_10/package.nix b/pkgs/by-name/ge/gexiv2_0_10/package.nix
index 23579adef8af..9a2d8e710a88 100644
--- a/pkgs/by-name/ge/gexiv2_0_10/package.nix
+++ b/pkgs/by-name/ge/gexiv2_0_10/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_43
-    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pygobject3 ]))
+    (python3.withPackages (ps: [ ps.pygobject3 ]))
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
