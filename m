From: "wtf9880" <231052470+wtf9880@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devtools-mcp: 0.9.9 -> 0.10.6
Date: Mon, 19 Oct 2026 11:36:42 +0000
Message-ID: <575966.patch.a64214b694d0@nixpkgs.nixlore.dev>
In-Reply-To: <575966@nixpkgs.nixlore.dev>
References: <575966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575966/commits/a64214b694d0d3570f061c14b12a8629336e019f
X-GitHub-Login: wtf9880
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-devtools-mcp/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
index fb87d07a6648..9196d438076f 100644
--- a/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
+++ b/pkgs/by-name/fi/firefox-devtools-mcp/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "firefox-devtools-mcp";
-  version = "0.9.9";
+  version = "0.10.6";
 
   __structuredAttrs = true;
 
@@ -17,18 +17,10 @@ buildNpmPackage (finalAttrs: {
     owner = "mozilla";
     repo = "firefox-devtools-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bz6LkiUbgu81OnPv6xegmo7EYVgGJdlbB5HZsW4QO/Q=";
+    hash = "sha256-Z3cxGgJia1QrYewLGjmVR1f6daZNI+K4qGFg3vYIN6M=";
   };
 
-  npmDepsHash = "sha256-JnAivSiThEm+EPm6gY08zQfD/aaF2sLfz6YSfsle9uE=";
-
-  # 0.9.9 ships a stale hardcoded server version (0.7.1) in constants.ts; upstream switched to
-  # build-time injection right after release (Bug 2050918), so this substitution should be dropped
-  # once that fix lands in a tagged release.
-  postPatch = ''
-    substituteInPlace src/config/constants.ts \
-      --replace-fail "'0.7.1'" "'${finalAttrs.version}'"
-  '';
+  npmDepsHash = "sha256-x6MnmMZPDQtBC2p7oL5p9yWlI9CkvvzoPB323OMCzv0=";
 
   nativeBuildInputs = [ makeWrapper ];
 
