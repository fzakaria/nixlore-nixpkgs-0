From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: mark as broken for 32-bit buildPlatforms
Date: Wed, 27 Aug 2025 20:31:17 +0000
Message-ID: <437659.patch.522edf612069@nixpkgs.nixlore.dev>
In-Reply-To: <437659@nixpkgs.nixlore.dev>
References: <437659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437659/commits/522edf6120693f924a03a18ab4faa6267abb3bf0
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follows the same rationale as firefox{,-beta} also being marked as broken for these platforms.
`pkgsCross.gnu32.uv` is capable of executing `uv init --build-backend=uv`, so cross-compilation seems to work
---
 pkgs/by-name/uv/uv/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index ce3acab23aa7..c91c318c34a8 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -81,5 +81,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       prince213
     ];
     mainProgram = "uv";
+
+    # Builds on 32-bit platforms fails with "out of memory" since at least 0.8.6.
+    # We don't place this in `badPlatforms` because cross-compilation on 64-bit
+    # machine may work, e.g. `pkgsCross.gnu32.uv`.
+    broken = stdenv.buildPlatform.is32bit;
   };
 })
