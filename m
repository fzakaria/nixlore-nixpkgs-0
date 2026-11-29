From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: fix build with rocmSupport
Date: Sun, 29 Nov 2026 11:07:25 +0000
Message-ID: <594979.patch.fc3931c836ee@nixpkgs.nixlore.dev>
In-Reply-To: <594979@nixpkgs.nixlore.dev>
References: <594979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594979/commits/fc3931c836ee173ae750cd71d23c9c770cffda66
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 9626d7612540db62e38ede092d7d8610532beb05)
---
 pkgs/by-name/ob/obliteratus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
index 3737cbf1df56..c521ef35ce34 100644
--- a/pkgs/by-name/ob/obliteratus/package.nix
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -97,6 +97,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
     "test_output_dtype_preserved"
+  ]
+  ++ lib.optionals pythonPackages.torch.rocmSupport [
+    # The ROCm runtime warns on stderr that /sys/class/kfd does not exist in the sandbox,
+    # and this test asserts that the UI subprocess writes nothing to stderr
+    "test_gradio_application_constructs_without_public_listener"
   ];
 
   passthru.updateScript = nix-update-script {
