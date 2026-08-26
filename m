From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gerbera: enable strictDeps & __structuredAttrs
Date: Wed, 26 Aug 2026 13:40:20 +0000
Message-ID: <556738.patch.610cbf0d0240@nixpkgs.nixlore.dev>
In-Reply-To: <556738@nixpkgs.nixlore.dev>
References: <556738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556738/commits/610cbf0d0240b34848fc2e4fa15b6acd962e1002
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbera/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index 5babae92e776..3cdcfa07c1a8 100644
--- a/pkgs/by-name/ge/gerbera/package.nix
+++ b/pkgs/by-name/ge/gerbera/package.nix
@@ -211,6 +211,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ map (e: "-DWITH_${e.name}=${if e.enable then "ON" else "OFF"}") options;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
