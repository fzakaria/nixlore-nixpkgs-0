From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/k3s: cover bundled traefik deployment in auto deploy charts test
Date: Mon, 01 Sep 2025 18:45:36 +0000
Message-ID: <439288.patch.5b918c8e9272@nixpkgs.nixlore.dev>
In-Reply-To: <439288@nixpkgs.nixlore.dev>
References: <439288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439288/commits/5b918c8e92724d43fefaa57d4c9db70e461b1a72
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/auto-deploy-charts.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/k3s/auto-deploy-charts.nix b/nixos/tests/k3s/auto-deploy-charts.nix
index e06dbf05051f..fe4c8ca4690d 100644
--- a/nixos/tests/k3s/auto-deploy-charts.nix
+++ b/nixos/tests/k3s/auto-deploy-charts.nix
@@ -1,4 +1,5 @@
-# Tests whether container images are imported and auto deploying Helm charts work
+# Tests whether container images are imported and auto deploying Helm charts,
+# including the bundled traefik, work
 import ../make-test-python.nix (
   {
     k3s,
@@ -64,7 +65,6 @@ import ../make-test-python.nix (
             "--disable local-storage"
             "--disable metrics-server"
             "--disable servicelb"
-            "--disable traefik"
           ];
           images = [
             # Provides the k3s Helm controller
@@ -148,6 +148,8 @@ import ../make-test-python.nix (
         assert hello_output.rstrip() == "Hello, world!", f"unexpected output of hello job: {hello_output}"
         assert values_file_output.rstrip() == "Hello, file!", f"unexpected output of values file job: {values_file_output}"
         assert advanced_output.rstrip() == "advanced hello", f"unexpected output of advanced job: {advanced_output}"
+        # wait for bundled traefik deployment
+        machine.wait_until_succeeds("kubectl -n kube-system rollout status deployment traefik", timeout=180)
       '';
   }
 )
