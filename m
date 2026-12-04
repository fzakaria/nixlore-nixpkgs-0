From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nccl: stabilize source hash across tag changes
Date: Fri, 04 Dec 2026 01:32:38 +0000
Message-ID: <597291.patch.2eb0827ef08f@nixpkgs.nixlore.dev>
In-Reply-To: <597291@nixpkgs.nixlore.dev>
References: <597291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597291/commits/2eb0827ef08fd9aff670a50e03b96622afd6c7e8
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.2-sol
---
 pkgs/development/cuda-modules/packages/nccl.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 1eb190a74720..e70c06e2f4e1 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -70,19 +70,17 @@ backendStdenv.mkDerivation (finalAttrs: {
     repo = "nccl";
     tag = "v${finalAttrs.version}";
     hash = getAttr finalAttrs.version {
-      "2.32.7-1" = "sha256-MlUF8m2yBTGcfq0t6Fd5W3rpsmQNC38EXctdfY/eVYs=";
+      "2.32.7-1" = "sha256-p1vCnSZyDDjNQVALGqJs1b6diPhMdvODdmyXu20Z1EE=";
       "2.28.7-1" = "sha256-NM19OiBBGmv3cGoVoRLKSh9Y59hiDoei9NIrRnTqWeA=";
       "2.26.6-1" = "sha256-vkWMGXCy+dIpYCecdafmOAGlnfRxIQ5Y2ZQuMjinraI=";
       "2.25.1-1" = "sha256-3snh0xdL9I5BYqdbqdl+noizJoI38mZRVOJChgEE1I8=";
     };
-    # .git_archival.txt is marked with `export-subst` attribute since
-    # https://github.com/NVIDIA/nccl/commit/76c747405b7846240eaaf4e50f8ee238a5c07ba6
-    # %(describe...) expression generates string like `nccl4py-v0.6.0-3-g12df1a11af`,
-    # but leaves the length of the commit hash prefix up to GitHub's whim that changes
-    # trim everything after `-g` to keep only more stable and predictable parts of this value
+    # GitHub expands the Git description when generating the archive, and new
+    # tags can change it for the same commit. The native library build can drop
+    # this Python version metadata before hashing the source.
     postFetch = ''
       if [ -f "$out/bindings/nccl4py/.git_archival.txt" ]; then
-        sed -E -i 's/^(describe-name: .*)-g[0-9a-h]+/\1/' "$out/bindings/nccl4py/.git_archival.txt"
+        sed -i '/^describe-name:/d' "$out/bindings/nccl4py/.git_archival.txt"
       fi
     '';
   };
