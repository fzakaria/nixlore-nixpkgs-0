From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: add cudaCapabilities argument
Date: Sat, 02 May 2026 18:17:15 +0000
Message-ID: <515928.patch.4502f1634160@nixpkgs.nixlore.dev>
In-Reply-To: <515928@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928/commits/4502f163416089731c099be6e22b37585c2e98a3
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetson devices need their own CUDA capabilities, so the default jobset cannot build packages for them. With this argument, Hydra can declare a separate jobset for each device.

A Jetson Orin jobset needs three arguments, because release-lib takes the job names from the system that evaluates them:

```nix
system = "aarch64-linux";
supportedSystems = [ "aarch64-linux" ];
cudaCapabilities = [ "8.7" ];
```

Assisted-by: Claude Opus 5.5
---
 pkgs/top-level/release-cuda.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 8e8561b85a57..6dfa476ee986 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -21,6 +21,8 @@ in
     "aarch64-linux"
   ],
   variant ? "cuda",
+  # The empty list uses default CUDA capabilities
+  cudaCapabilities ? [ ],
   # Attributes passed to nixpkgs.
   nixpkgsArgs ? {
     config = {
@@ -33,7 +35,8 @@ in
 
       # Don't evaluate duplicate and/or deprecated attributes
       allowAliases = false;
-    };
+    }
+    // lib.optionalAttrs (cudaCapabilities != [ ]) { inherit cudaCapabilities; };
 
     __allowFileset = false;
   },
