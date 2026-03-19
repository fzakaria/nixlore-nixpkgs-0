From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-sans: remove __MACOSX folder causing conflicts
Date: Thu, 19 Mar 2026 21:02:13 +0000
Message-ID: <501413.patch.e49bc5754416@nixpkgs.nixlore.dev>
In-Reply-To: <501413@nixpkgs.nixlore.dev>
References: <501413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501413/commits/e49bc57544169ec6bbbcb7254ae292cb6f2578fe
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fira-sans/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fi/fira-sans/package.nix b/pkgs/by-name/fi/fira-sans/package.nix
index c7ef979a1716..163e81ef8258 100644
--- a/pkgs/by-name/fi/fira-sans/package.nix
+++ b/pkgs/by-name/fi/fira-sans/package.nix
@@ -21,6 +21,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
+  postInstall = ''
+    rm -r "__MACOSX"
+  '';
+
   nativeBuildInputs = [ installFonts ];
 
   meta = {
