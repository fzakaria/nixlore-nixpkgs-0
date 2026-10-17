From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kops_1_34: init at 1.34.3
Date: Sat, 17 Oct 2026 17:06:14 +0000
Message-ID: <575334.patch.57ef7941db87@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/57ef7941db874e9c6a8198bcec8386aed8d569d4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kubernetes/kops/releases/tag/v1.34.3

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/applications/networking/cluster/kops/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index a00567defd6e..6fb32a93b1af 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -24,4 +24,10 @@ in
     sha256 = "sha256-VnnKWcU83yqsKW54Q1tr99/Ln8ppMyB7GLl70rUFGDY=";
     rev = "v${finalAttrs.version}";
   });
+
+  kops_1_34 = mkKops (finalAttrs: {
+    version = "1.34.3";
+    sha256 = "sha256-ERF/k12bfiZ2vK7kN3V+uhGcysRtxxL3YvrDefNkuTg=";
+    rev = "v${finalAttrs.version}";
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68f34679fd32..2347457bb96f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10261,6 +10261,7 @@ with pkgs;
     kops_1_31
     kops_1_32
     kops_1_33
+    kops_1_34
     ;
   kops = kops_1_33;
 
