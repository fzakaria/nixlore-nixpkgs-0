From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] kops_1_35: init at 1.35.2
Date: Sat, 17 Oct 2026 17:06:15 +0000
Message-ID: <575334.patch.093ac27305f1@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/093ac27305f13148d311fda3be66fe1cf824c6b7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kubernetes/kops/releases/tag/v1.35.2

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/applications/networking/cluster/kops/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 6fb32a93b1af..bc829a102a96 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -30,4 +30,10 @@ in
     sha256 = "sha256-ERF/k12bfiZ2vK7kN3V+uhGcysRtxxL3YvrDefNkuTg=";
     rev = "v${finalAttrs.version}";
   });
+
+  kops_1_35 = mkKops (finalAttrs: {
+    version = "1.35.2";
+    sha256 = "sha256-PQSjCmuaOZ3lEaThnjZDMSQVRG8bq2iMotnfo34OSFM=";
+    rev = "v${finalAttrs.version}";
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2347457bb96f..0dc2abe0f7d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10262,6 +10262,7 @@ with pkgs;
     kops_1_32
     kops_1_33
     kops_1_34
+    kops_1_35
     ;
   kops = kops_1_33;
 
