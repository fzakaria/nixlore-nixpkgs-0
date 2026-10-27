From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/43] ioquake3: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:38 +0000
Message-ID: <579597.patch.2a45a9defca4@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/2a45a9defca4b870d40c594effc3987a321a925d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/io/ioquake3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 44aac924ac43..e8f6e4008640 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     install -Dm644 ${finalAttrs.src}/misc/quake3.svg \
       $out/share/icons/hicolor/scalable/apps/ioquake3.svg
+    install -Dm644 ${finalAttrs.src}/misc/linux/org.ioquake3.ioquake3.metainfo.xml -t $out/share/metainfo
     makeWrapper $out/share/ioquake3/ioq3ded $out/bin/ioq3ded
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
