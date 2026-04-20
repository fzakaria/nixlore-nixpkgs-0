From: "Gabriele Modena" <gmodena@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_16: enable __structuredAttrs for nixpkgs-vet compliance
Date: Mon, 20 Apr 2026 09:52:53 +0000
Message-ID: <511699.patch.2c0a9dcfc516@nixpkgs.nixlore.dev>
In-Reply-To: <511699@nixpkgs.nixlore.dev>
References: <511699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511699/commits/2c0a9dcfc516ea022c7c9a593b5a00158befc998
X-GitHub-Login: gmodena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes NPV-166 error in nixpkgs-vet which requires new package aliases
to explicitly set __structuredAttrs = true in pkgs/top-level/all-packages.nix.
The underlying zig package already has this attribute set in generic.nix,
but the alias must explicitly propagate it to satisfy the vet check.

Signed-off-by: Gabriele Modena <gmodena@pm.me>
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e6cc40f54d9..ee88e2a56ede 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7573,7 +7573,9 @@ with pkgs;
       zig_0_13 = zigPackages."0.13";
       zig_0_14 = zigPackages."0.14";
       zig_0_15 = zigPackages."0.15";
-      zig_0_16 = zigPackages."0.16";
+      zig_0_16 = zigPackages."0.16".overrideAttrs (_: {
+        __structuredAttrs = true;
+      });
     })
     zigPackages
     zig_0_13
