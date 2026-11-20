From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: add cpe for tracking
Date: Fri, 20 Nov 2026 16:17:08 +0000
Message-ID: <590900.patch.4548f692497c@nixpkgs.nixlore.dev>
In-Reply-To: <590900@nixpkgs.nixlore.dev>
References: <590900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590900/commits/4548f692497c6f34ca4a42f2c48f9e81af45389f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zstd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zs/zstd/package.nix b/pkgs/by-name/zs/zstd/package.nix
index 308379f87a53..d367d5590073 100644
--- a/pkgs/by-name/zs/zstd/package.nix
+++ b/pkgs/by-name/zs/zstd/package.nix
@@ -167,6 +167,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3; # Or, at your opinion, GPL-2.0-only.
     mainProgram = "zstd";
     platforms = lib.platforms.all;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "facebook" finalAttrs.version // {
+      product = "zstandard";
+    };
     maintainers = [ ];
     pkgConfigModules = [ "libzstd" ];
   };
