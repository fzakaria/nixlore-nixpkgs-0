From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: fix build with rocmSupport
Date: Sun, 22 Nov 2026 20:55:41 +0000
Message-ID: <591844.patch.9626d7612540@nixpkgs.nixlore.dev>
In-Reply-To: <591844@nixpkgs.nixlore.dev>
References: <591844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591844/commits/9626d7612540db62e38ede092d7d8610532beb05
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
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
