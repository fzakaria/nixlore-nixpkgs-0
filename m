From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: Raise memory limit for Node.js build
Date: Wed, 17 Jun 2026 05:55:21 +0000
Message-ID: <532541.patch.0fcb265f914f@nixpkgs.nixlore.dev>
In-Reply-To: <532541@nixpkgs.nixlore.dev>
References: <532541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532541/commits/0fcb265f914f557ee8cf08a5d6b069cd5e84b9cd
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 5a5739564494..e6f428405645 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -93,6 +93,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    # used upstream for builds: https://github.com/anyproto/anytype-ts/blob/5d66657f764c0649410e37c9e9c06e3ff18487ee/.github/workflows/build.yml#L192.
+    NODE_OPTIONS = "--max-old-space-size=8192";
   };
 
   nativeBuildInputs = [
