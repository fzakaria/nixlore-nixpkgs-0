From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musescore: enable strictDeps & __structuredAttrs
Date: Tue, 02 Jun 2026 22:44:11 +0000
Message-ID: <527324.patch.2c0e7c74de3c@nixpkgs.nixlore.dev>
In-Reply-To: <527324@nixpkgs.nixlore.dev>
References: <527324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527324/commits/2c0e7c74de3c197f9af889db026e115141207c05
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With strictDeps disabled, and the manual overrideScope described at
[discourse][1], if qttools is forgotten from the `overrideScope`
attribute set argument, the `qtdeclarative` it propagates is used
eventually by musescore, causing the [bug][2] to persist. With
strictDeps enabled, we are sure that no propagated qtdeclarative from
qttools will be used by the final executable.

[1]: https://discourse.nixos.org/t/rfc-nix-function-that-overrides-a-scope-with-automatic-inheritance-propagation/78025
[2]: https://github.com/NixOS/nixpkgs/issues/526825
---
 pkgs/by-name/mu/musescore/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index d3ac130aa3d3..0deadb2f1cfe 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -181,6 +181,9 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages'.qtwayland
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p "$out/Applications"
     mv "$out/mscore.app" "$out/Applications/mscore.app"
