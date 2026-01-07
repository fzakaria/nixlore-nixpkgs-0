From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: add license to be in complaince
Date: Wed, 07 Jan 2026 13:27:39 +0000
Message-ID: <477742.patch.d58aaec83e30@nixpkgs.nixlore.dev>
In-Reply-To: <477742@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742/commits/d58aaec83e30c27a90217efccbff5f48b9a531d1
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major legal issue that could have been missed for a simple nix
eval.
---
 pkgs/by-name/ap/apple-sdk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 2a0dabd97ae0..68cce0f09695 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -107,6 +107,9 @@ stdenvNoCC.mkDerivation (
     meta = {
       description = "Frameworks and libraries required for building packages on Darwin";
       homepage = "https://developer.apple.com";
+      # NOTE: We only strip the SDK to only symbol lists & header files for interoperability all encumbered binary code is removed.
+      # Please see ....
+      license = lib.licenses.free;
       teams = [ lib.teams.darwin ];
       platforms = lib.platforms.darwin;
       badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
