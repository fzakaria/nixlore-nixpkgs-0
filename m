From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/53] jellytui: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:23 +0000
Message-ID: <598188.patch.1365b9e861f7@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/1365b9e861f7371d20d0712cef0c18baa86ab460
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellytui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jellytui/package.nix b/pkgs/by-name/je/jellytui/package.nix
index 1bf19ed0aba4..ba19238cd532 100644
--- a/pkgs/by-name/je/jellytui/package.nix
+++ b/pkgs/by-name/je/jellytui/package.nix
@@ -6,6 +6,7 @@
   mpv,
   openssl,
   makeWrapper,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage {
   pname = "jellytui";
@@ -41,6 +42,8 @@ rustPlatform.buildRustPackage {
       --prefix PATH : ${lib.makeBinPath [ mpv ]}
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "TUI client for Jellyfin, using mpv";
     homepage = "https://github.com/tyrantlink/jellytui";
