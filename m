From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsidplayfp: Ignore tags with letters in them
Date: Sat, 11 Apr 2026 15:02:04 +0000
Message-ID: <508994.patch.9dcebe2c85a1@nixpkgs.nixlore.dev>
In-Reply-To: <508994@nixpkgs.nixlore.dev>
References: <508994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508994/commits/9dcebe2c85a101f019d08b9645ee127a19ed23e0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to keep adding suffixes to this exclusion rule... Just ignore anything that has a letter in it.

Leading `v` is stripped before the check, so this should work fine.
---
 pkgs/by-name/li/libsidplayfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 4d3bec4e0db7..dab256cfe4ad 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater {
       rev-prefix = "v";
-      ignoredVersions = "(a|rc)";
+      ignoredVersions = "[a-zA-Z]";
     };
   };
 
