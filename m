From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/k3s: replace usages of hiPrio with lib.hiPrio
Date: Wed, 26 Nov 2025 21:11:26 +0000
Message-ID: <465376.patch.88a9e6ab2a4e@nixpkgs.nixlore.dev>
In-Reply-To: <465376@nixpkgs.nixlore.dev>
References: <465376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465376/commits/88a9e6ab2a4ef9b83ade1783fbf5adf85276786e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/auto-deploy.nix | 2 +-
 nixos/tests/k3s/single-node.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/k3s/auto-deploy.nix b/nixos/tests/k3s/auto-deploy.nix
index d8ca4822abf0..6539284b4e3e 100644
--- a/nixos/tests/k3s/auto-deploy.nix
+++ b/nixos/tests/k3s/auto-deploy.nix
@@ -11,7 +11,7 @@ import ../make-test-python.nix (
       name = "k3s-pause-image-env";
       paths = with pkgs; [
         tini
-        (hiPrio coreutils)
+        (lib.hiPrio coreutils)
         busybox
       ];
     };
diff --git a/nixos/tests/k3s/single-node.nix b/nixos/tests/k3s/single-node.nix
index 4ce38f5ceef0..0a6f688afddc 100644
--- a/nixos/tests/k3s/single-node.nix
+++ b/nixos/tests/k3s/single-node.nix
@@ -11,7 +11,7 @@ import ../make-test-python.nix (
       name = "k3s-pause-image-env";
       paths = with pkgs; [
         tini
-        (hiPrio coreutils)
+        (lib.hiPrio coreutils)
         busybox
       ];
     };
