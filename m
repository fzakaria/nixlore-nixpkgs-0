From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadow: enable structuredAttrs
Date: Mon, 31 Aug 2026 09:43:50 +0000
Message-ID: <558320.patch.bb55928b0c02@nixpkgs.nixlore.dev>
In-Reply-To: <558320@nixpkgs.nixlore.dev>
References: <558320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558320/commits/bb55928b0c02b404e31110a73f83cc0e955c1019
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 8e7b96d1dcb9..4493416a5e43 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.buildPlatform != stdenv.hostPlatform
   ) stdenv.shellPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/shadow-maint/shadow";
     description = "Suite containing authentication-related tools such as passwd and su";
