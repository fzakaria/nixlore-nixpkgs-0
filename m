From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] w3m: enable strictDeps
Date: Fri, 20 Nov 2026 18:43:44 +0000
Message-ID: <590957.patch.72a224267253@nixpkgs.nixlore.dev>
In-Reply-To: <590957@nixpkgs.nixlore.dev>
References: <590957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590957/commits/72a2242672531960dfa1b36a9a3fb004a0ae779f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index bc2a8e4f1e1f..6e1bfc674fb9 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -95,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional graphicsSupport imlib2
   ++ lib.optional x11Support libx11;
 
+  strictDeps = true;
+
   postInstall = lib.optionalString graphicsSupport ''
     ln -s $out/libexec/w3m/w3mimgdisplay $out/bin
   '';
