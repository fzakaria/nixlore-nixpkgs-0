From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesuite: include upstream patch for gcc 15
Date: Sun, 21 Dec 2025 20:53:32 +0000
Message-ID: <473080.patch.69247eec82ef@nixpkgs.nixlore.dev>
In-Reply-To: <473080@nixpkgs.nixlore.dev>
References: <473080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473080/commits/69247eec82efd2b1a8fa15d298f8789e8a35219c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LimeSuite currently fails to build under GCC 15, due to C23
incompatibilities. Upstream has already merged a patch to fix this, but
it has not yet made it to a release, so we include it here.
---
 pkgs/applications/radio/limesuite/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
index 2b7492d8fbf2..b9cbc8d0210b 100644
--- a/pkgs/applications/radio/limesuite/default.nix
+++ b/pkgs/applications/radio/limesuite/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch";
       hash = "sha256-OASki3bISJvV7wjMz0pBT3kO5RvJ5BnymiF6ruHkCJ8=";
     })
+    # Fixes for C23 (GCC 15). Remove upon next version bump
+    (fetchpatch {
+      url = "https://github.com/myriadrf/LimeSuite/commit/524cd2e548b11084e6f739b2dfe0f958c2e30354.patch";
+      hash = "sha256-wxwhFjXcIgBMTJoJ6efdtyttxMFZviCTXtEb2qFX9yU=";
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
