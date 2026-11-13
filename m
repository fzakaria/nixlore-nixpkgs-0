From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-unwrapped: fix intermittend build failure on aarch64
Date: Fri, 13 Nov 2026 13:53:20 +0000
Message-ID: <587688.patch.6b8b4480e660@nixpkgs.nixlore.dev>
In-Reply-To: <587688@nixpkgs.nixlore.dev>
References: <587688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587688/commits/6b8b4480e66028d47b2ee5983660477fbdef62a9
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this failure only occurs if the builder is contested enough,
which so far was only observed for the aarch64 build
but it shouldn't hurt including it for all targets.
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 0b76d1ad6f3f..d1f67d995511 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -30,6 +30,16 @@ python3Packages.buildPythonApplication rec {
     ./authlib.patch
   ];
 
+  postPatch = ''
+    # the timeout for some tests is too tight, causing the build to fail
+    # if the builder is too contested. the earliest example of these
+    # intermittend failures i could find was
+    # https://hydra.nixos.org/build/349689621/step/1/log/tail
+    # See: https://github.com/element-hq/synapse/pull/20517
+    substituteInPlace tests/server.py tests/unittest.py \
+      --replace-fail "loop_count > 100" "loop_count > 5000"
+  '';
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     hash = "sha256-zs6nvOvCh45GDyEIsqMn9PwqibjEx2f91sXqqmQVZRQ=";
