From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/43] monero-gui: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:45 +0000
Message-ID: <579597.patch.55be2b7ae973@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/55be2b7ae9737c4e679bbfcce6740a4f68aed6ab
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/mo/monero-gui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index d2b4b48e76a2..8166af811536 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -134,6 +134,11 @@ stdenv.mkDerivation (finalAttrs: {
         $src/images/appicons/$size.png \
         $out/share/icons/hicolor/$size/apps/monero.png
     done;
+
+    install -Dm644 $src/share/org.getmonero.Monero.metainfo.xml -t $out/share/metainfo
+    # remove the release template line, which is not valid XML
+    substituteInPlace $out/share/metainfo/org.getmonero.Monero.metainfo.xml \
+      --replace-fail '<release version="<version>" date="<date>"/>' ""
   '';
 
   meta = {
