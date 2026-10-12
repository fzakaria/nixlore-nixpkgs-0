From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.torchWithXpu: init
Date: Mon, 12 Oct 2026 17:31:32 +0000
Message-ID: <573288.patch.ff215396d05e@nixpkgs.nixlore.dev>
In-Reply-To: <573288@nixpkgs.nixlore.dev>
References: <573288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573288/commits/ff215396d05ee43b409910ef4864597a42959357
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the Intel GPU (XPU) build of torch so that Hydra builds and
caches it, like torchWithRocm.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3af8e67c2722..5bf3e16074ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20982,6 +20982,12 @@ self: super: with self; {
 
   torchWithVulkan = self.torch.override { vulkanSupport = true; };
 
+  torchWithXpu = self.torch.override {
+    xpuSupport = true;
+    cudaSupport = false;
+    rocmSupport = false;
+  };
+
   torchWithoutCuda = self.torch.override { cudaSupport = false; };
 
   torchWithoutRocm = self.torch.override { rocmSupport = false; };
