From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] duktape: enable strictDeps
Date: Fri, 20 Nov 2026 11:54:21 +0000
Message-ID: <590830.patch.1c28763bbd95@nixpkgs.nixlore.dev>
In-Reply-To: <590830@nixpkgs.nixlore.dev>
References: <590830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590830/commits/1c28763bbd95c073a0a321a714bdd96e162554dd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duktape/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index 21d6e7d7783d..b06e1f89dcd8 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
+  strictDeps = true;
+
   buildPhase = ''
     make -f Makefile.cmdline
   ''
