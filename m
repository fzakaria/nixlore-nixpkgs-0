From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoprefixer: Prune non-prod deps before install
Date: Wed, 21 Oct 2026 03:40:08 +0000
Message-ID: <576664.patch.11e79fdafd9e@nixpkgs.nixlore.dev>
In-Reply-To: <576664@nixpkgs.nixlore.dev>
References: <576664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576664/commits/11e79fdafd9ec26e97fb5f8c95545372db2fa4e8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~90MB on installation
---
 pkgs/by-name/au/autoprefixer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
index d84c4dce6776..7e1a90dfaf53 100644
--- a/pkgs/by-name/au/autoprefixer/package.nix
+++ b/pkgs/by-name/au/autoprefixer/package.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+
     mkdir $out
     mv bin/ $out
     mv lib/ $out
