From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lact: don't patch desktop files
Date: Sat, 16 Aug 2025 07:02:55 +0000
Message-ID: <434159.patch.ca9b9f321c89@nixpkgs.nixlore.dev>
In-Reply-To: <434159@nixpkgs.nixlore.dev>
References: <434159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434159/commits/ca9b9f321c892bd0293c9fddc4fdf9bff9f93082
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a common practice in Nixpkgs and should be avoided.
---
 pkgs/by-name/la/lact/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index b72bf30fdbf1..f54ef55f417b 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -87,9 +87,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace res/lactd.service \
       --replace-fail ExecStart={lact,$out/bin/lact}
 
-    substituteInPlace res/io.github.ilya_zlobintsev.LACT.desktop \
-      --replace-fail Exec={lact,$out/bin/lact}
-
     # read() looks for the database in /usr/share so we use read_from_file() instead
     substituteInPlace lact-daemon/src/server/handler.rs \
       --replace-fail 'Database::read()' 'Database::read_from_file("${hwdata}/share/hwdata/pci.ids")'
