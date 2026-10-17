From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] kops_1_36: init at 1.36.2
Date: Sat, 17 Oct 2026 17:06:16 +0000
Message-ID: <575334.patch.d72d712b0333@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/d72d712b033320cd756c47748e003ddb5fbf5268
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kubernetes/kops/releases/tag/v1.36.2

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/applications/networking/cluster/kops/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index bc829a102a96..4bf160497c63 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -36,4 +36,10 @@ in
     sha256 = "sha256-PQSjCmuaOZ3lEaThnjZDMSQVRG8bq2iMotnfo34OSFM=";
     rev = "v${finalAttrs.version}";
   });
+
+  kops_1_36 = mkKops (finalAttrs: {
+    version = "1.36.2";
+    sha256 = "sha256-XKehbH0zk07xizLPETctPBrf2NqT+dwURJqKg5568kg=";
+    rev = "v${finalAttrs.version}";
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0dc2abe0f7d9..651a1ea1f429 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10263,6 +10263,7 @@ with pkgs;
     kops_1_33
     kops_1_34
     kops_1_35
+    kops_1_36
     ;
   kops = kops_1_33;
 
