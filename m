From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openthread-border-router: don't install firewall script
Date: Wed, 21 Oct 2026 14:30:02 +0000
Message-ID: <576866.patch.a2e20c00c024@nixpkgs.nixlore.dev>
In-Reply-To: <576866@nixpkgs.nixlore.dev>
References: <576866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576866/commits/a2e20c00c024f97a6fb92fc4ec4b5bd486ba4844
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script was only useful for the non-nftables backend, which we are no
longer using.
---
 pkgs/by-name/op/openthread-border-router/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index f9e5c42bef43..f27fdb391baf 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -61,10 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     libmnl
   ];
 
-  postInstall = ''
-    install -Dm555 -t $out/bin ../script/otbr-firewall
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" false)
     (lib.cmakeBool "INSTALL_SYSTEMD_UNIT" false)
