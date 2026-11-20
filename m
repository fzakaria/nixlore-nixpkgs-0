From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: add cpe for tracking
Date: Fri, 20 Nov 2026 16:38:32 +0000
Message-ID: <590906.patch.7583b8b903c0@nixpkgs.nixlore.dev>
In-Reply-To: <590906@nixpkgs.nixlore.dev>
References: <590906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590906/commits/7583b8b903c09304c6fe191d6fc3b953575a7037
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4548f692497c6f34ca4a42f2c48f9e81af45389f)
---
 pkgs/tools/compression/zstd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index a014b652d313..60f7355ec3bb 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -160,6 +160,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ bsd3 ]; # Or, at your opinion, GPL-2.0-only.
     mainProgram = "zstd";
     platforms = lib.platforms.all;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "facebook" finalAttrs.version // {
+      product = "zstandard";
+    };
     maintainers = [ ];
     pkgConfigModules = [ "libzstd" ];
   };
