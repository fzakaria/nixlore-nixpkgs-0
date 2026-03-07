From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] magma-cuda-static: drop
Date: Sat, 07 Mar 2026 18:50:01 +0000
Message-ID: <497669.patch.d237ebd2f697@nixpkgs.nixlore.dev>
In-Reply-To: <497669@nixpkgs.nixlore.dev>
References: <497669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497669/commits/d237ebd2f6971c83d9121344427262f34b14fbb4
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 4 ++--
 pkgs/top-level/aliases.nix                               | 1 +
 pkgs/top-level/all-packages.nix                          | 4 ----
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index f16d1cb2cc82..235a3ee563a5 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -15,14 +15,14 @@
   autoAddDriverRunpath,
   effectiveMagma ?
     if cudaSupport then
-      magma-cuda-static
+      magma-cuda
     else if rocmSupport then
       magma-hip
     else
       magma,
   magma,
   magma-hip,
-  magma-cuda-static,
+  magma-cuda,
   # Use the system NCCL as long as we're targeting CUDA on a supported platform.
   useSystemNccl ? (cudaSupport && cudaPackages.nccl.meta.available || rocmSupport),
   MPISupport ? false,
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c096cfd91e4..a16685aa12e1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1275,6 +1275,7 @@ mapAliases {
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
+  magma-cuda-static = throw "'magma-cuda-static' has been removed, use 'magma-cuda' package instead."; # Added 2026-03-07
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magma_2_7_2 = throw "'magma_2_7_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magpie = throw "'magpie' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51b83fe3ce19..9d7c065968dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11601,10 +11601,6 @@ with pkgs;
     rocmSupport = false;
   };
 
-  magma-cuda-static = magma-cuda.override {
-    static = true;
-  };
-
   magma-hip = magma.override {
     cudaSupport = false;
     rocmSupport = true;
