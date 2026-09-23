From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] clickhouse: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:25 +0000
Message-ID: <566094.patch.256511bd011c@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/256511bd011ccca65cb19d0509c560716cc71213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`struct open_how` is actually defined now, even though the value is set
to false.

Failing Hydra build: https://hydra.nixos.org/build/344143757
---
 pkgs/by-name/cl/clickhouse/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 4616222f3363..ec64d528972a 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -130,6 +130,9 @@ llvmStdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs src/ utils/
+
+    substituteInPlace contrib/liburing-cmake/CMakeLists.txt \
+      --replace-fail "set (LIBURING_CONFIG_HAS_OPEN_HOW        FALSE)" "set (LIBURING_CONFIG_HAS_OPEN_HOW        TRUE)"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/tools.cmake \
