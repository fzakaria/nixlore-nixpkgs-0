From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/43] m8c: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:42 +0000
Message-ID: <579597.patch.7c9ba67604d2@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/7c9ba67604d2916c7d0a7e0735d06a24333c7617
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/m8/m8c/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/m8/m8c/package.nix b/pkgs/by-name/m8/m8c/package.nix
index 27455eecd011..2b1cedfe246d 100644
--- a/pkgs/by-name/m8/m8c/package.nix
+++ b/pkgs/by-name/m8/m8c/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     libserialport
   ];
 
+  postInstall = ''
+    install -Dm644 ../package/appimage/m8c.appdata.xml -t $out/share/metainfo
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
