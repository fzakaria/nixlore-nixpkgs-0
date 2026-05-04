From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] stix-two: only install woff from otf source
Date: Mon, 04 May 2026 00:58:52 +0000
Message-ID: <516291.patch.69d5c18bfa1f@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/69d5c18bfa1fce28ccd10067e0806175ad1808f4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stix-two/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stix-two/package.nix b/pkgs/by-name/st/stix-two/package.nix
index 4af776424d53..0cc8be8d4923 100644
--- a/pkgs/by-name/st/stix-two/package.nix
+++ b/pkgs/by-name/st/stix-two/package.nix
@@ -14,6 +14,8 @@ stdenvNoCC.mkDerivation rec {
     "webfont"
   ];
 
+  preInstall = "rm -r static_ttf_woff2/";
+
   src = fetchzip {
     url = "https://github.com/stipub/stixfonts/raw/v${version}/zipfiles/STIX${
       builtins.replaceStrings [ "." ] [ "_" ] version
