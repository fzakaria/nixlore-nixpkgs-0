From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-pfn-extras: fix build with pytest 9.1 and torch 2.15
Date: Sat, 14 Nov 2026 14:30:18 +0000
Message-ID: <588200.patch.15c1b937b615@nixpkgs.nixlore.dev>
In-Reply-To: <588200@nixpkgs.nixlore.dev>
References: <588200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588200/commits/15c1b937b61559e04ad68ac7802abf764053bfbf
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../pytorch-pfn-extras/default.nix            | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index f0c5095ac67f..84dd0b13b373 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -51,7 +51,28 @@ buildPythonPackage (finalAttrs: {
     torchvision
   ];
 
-  pytestFlags = lib.optionals (pythonAtLeast "3.14") [
+  # Upstream's pytest.ini turns warnings into errors and only ignores the
+  # warnings its own CI sees, so newer pytest and torch releases break the
+  # test suite.
+  pytestFlags = [
+    # pytest 9.1 deprecated passing a non-Collection iterable to parametrize,
+    # which the tabular dataset tests do, so collection errors out.
+    "-Wignore::pytest.PytestRemovedIn10Warning"
+
+    # FutureWarning: `torch.jit.script` is deprecated. Please switch to
+    # `torch.compile` or `torch.export`.
+    # FutureWarning: optimizer parameters need to be organized in ordered
+    # collections, but the ordering of tensors in sets will change between
+    # runs. Please use a list instead. This will be an error in a future
+    # release.
+    "-Wignore::FutureWarning"
+
+    # UserWarning: Warning: Profiler clears events at the end of each cycle.
+    # Only events from the current cycle will be reported. To keep events
+    # across cycles, set acc_events=True.
+    "-Wignore::UserWarning"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
     # DeprecationWarning: `torch.jit.script` is not supported in Python 3.14+ and may break.
     # Please switch to `torch.compile` or `torch.export`.
     "-Wignore::DeprecationWarning"
