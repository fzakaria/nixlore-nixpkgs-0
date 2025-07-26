From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl: move to by-name
Date: Sat, 26 Jul 2025 20:04:46 +0000
Message-ID: <428686.patch.5d06cce58c3a@nixpkgs.nixlore.dev>
In-Reply-To: <428686@nixpkgs.nixlore.dev>
References: <428686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428686/commits/5d06cce58c3acfde5e889d88a8bc7851aa979049
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubernetes/kubectl.nix | 37 -------------------
 pkgs/by-name/ku/kubectl/package.nix           | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 37 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubernetes/kubectl.nix
 create mode 100644 pkgs/by-name/ku/kubectl/package.nix

diff --git a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
deleted file mode 100644
index b446f21cfdd5..000000000000
--- a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, kubernetes }:
-
-kubernetes.overrideAttrs (_: {
-  pname = "kubectl";
-
-  outputs = [
-    "out"
-    "man"
-    "convert"
-  ];
-
-  WHAT = lib.concatStringsSep " " [
-    "cmd/kubectl"
-    "cmd/kubectl-convert"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D _output/local/go/bin/kubectl -t $out/bin
-    install -D _output/local/go/bin/kubectl-convert -t $convert/bin
-
-    installManPage docs/man/man1/kubectl*
-
-    installShellCompletion --cmd kubectl \
-      --bash <($out/bin/kubectl completion bash) \
-      --fish <($out/bin/kubectl completion fish) \
-      --zsh <($out/bin/kubectl completion zsh)
-    runHook postInstall
-  '';
-
-  meta = kubernetes.meta // {
-    description = "Kubernetes CLI";
-    homepage = "https://github.com/kubernetes/kubectl";
-    mainProgram = "kubectl";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/ku/kubectl/package.nix b/pkgs/by-name/ku/kubectl/package.nix
new file mode 100644
index 000000000000..b446f21cfdd5
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl/package.nix
@@ -0,0 +1,37 @@
+{ lib, kubernetes }:
+
+kubernetes.overrideAttrs (_: {
+  pname = "kubectl";
+
+  outputs = [
+    "out"
+    "man"
+    "convert"
+  ];
+
+  WHAT = lib.concatStringsSep " " [
+    "cmd/kubectl"
+    "cmd/kubectl-convert"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D _output/local/go/bin/kubectl -t $out/bin
+    install -D _output/local/go/bin/kubectl-convert -t $convert/bin
+
+    installManPage docs/man/man1/kubectl*
+
+    installShellCompletion --cmd kubectl \
+      --bash <($out/bin/kubectl completion bash) \
+      --fish <($out/bin/kubectl completion fish) \
+      --zsh <($out/bin/kubectl completion zsh)
+    runHook postInstall
+  '';
+
+  meta = kubernetes.meta // {
+    description = "Kubernetes CLI";
+    homepage = "https://github.com/kubernetes/kubectl";
+    mainProgram = "kubectl";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faffed8b9dc5..3c0409acfed3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12808,7 +12808,6 @@ with pkgs;
 
   kubeval-schema = callPackage ../applications/networking/cluster/kubeval/schema.nix { };
 
-  kubectl = callPackage ../applications/networking/cluster/kubernetes/kubectl.nix { };
   kubectl-convert = kubectl.convert;
 
   kubectl-view-allocations =
