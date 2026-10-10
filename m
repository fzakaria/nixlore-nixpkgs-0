From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: 0.30.0 -> 0.35.3
Date: Sat, 10 Oct 2026 01:59:21 +0000
Message-ID: <572316.patch.b1039ce78ee7@nixpkgs.nixlore.dev>
In-Reply-To: <572316@nixpkgs.nixlore.dev>
References: <572316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572316/commits/b1039ce78ee716bd9a5552b76180758c30a7f3d3
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matthart1983/netwatch/blob/v0.35.3/CHANGELOG.md

Skip one test that cannot pass in the build sandbox:
collectors::connections::tests::controlled_polling_matrix_matches_independent_processes
spawns child processes and attributes their live TCP connections back by
PID, then asserts each flow was attributed to the right owner. The
children's sockets are not attributable inside the sandbox, so both flows
land in the "unknown" bucket and the assertion sees (0, 0, 2) where
(2, 0, 0) is expected.

The failure is new at 0.35.3 -- 0.30.0 builds clean on the same machine --
and it is environmental rather than a logic fault, so the single test is
skipped by name instead of disabling the suite. The other 1452 tests pass
(3 are ignored upstream).
---
 pkgs/by-name/ne/netwatch/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
index bd927445c3b7..376ce49e960d 100644
--- a/pkgs/by-name/ne/netwatch/package.nix
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -10,22 +10,31 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netwatch-tui";
-  version = "0.30.0";
+  version = "0.35.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "netwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pzkg7ME7qtAddeV9OIPwrbPqvQPOad11ryMui5Ma1xU=";
+    hash = "sha256-Fq0Nj7qd0J3ML/++3tm4O7XHkT/KMzhm/ca7ak3QYFo=";
   };
 
-  cargoHash = "sha256-Kj4sE9zuZIhorNwQcqmAcLGZuonzq8cfYyo91HWD/Tw=";
+  cargoHash = "sha256-PsR8Bv77Esrhn9Ax0PPtxuDngEOPlhYGhevGhyFzps0=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ libpcap ];
 
+  checkFlags = [
+    # Spawns child processes and attributes their live TCP connections back
+    # by PID, then asserts every flow was attributed correctly. In the build
+    # sandbox the children's sockets are not attributable, so the counts land
+    # in the "unknown" bucket instead: (0, 0, 2) where (2, 0, 0) is expected.
+    # New at 0.35.3 (0.30.0 built clean); the other 1452 tests pass.
+    "--skip=collectors::connections::tests::controlled_polling_matrix_matches_independent_processes"
+  ];
+
   doInstallCheck = true;
   nativeCheckInputs = [ versionCheckHook ];
 
