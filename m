From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubernetes: move to by-name
Date: Sat, 26 Jul 2025 20:04:45 +0000
Message-ID: <428686.patch.eb4af751b3af@nixpkgs.nixlore.dev>
In-Reply-To: <428686@nixpkgs.nixlore.dev>
References: <428686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428686/commits/eb4af751b3af8ff7ed8d6f1959f26c6fb76b9945
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubernetes/default.nix | 113 ------------------
 .../fixup-addonmanager-lib-path.patch         |  23 ----
 .../fixup-addonmanager-lib-path.patch         |  23 ++++
 pkgs/by-name/ku/kubernetes/package.nix        | 113 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 -
 5 files changed, 136 insertions(+), 137 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubernetes/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/kubernetes/fixup-addonmanager-lib-path.patch
 create mode 100644 pkgs/by-name/ku/kubernetes/fixup-addonmanager-lib-path.patch
 create mode 100644 pkgs/by-name/ku/kubernetes/package.nix

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
deleted file mode 100644
index 16d9c8b4f46b..000000000000
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  which,
-  makeWrapper,
-  rsync,
-  installShellFiles,
-  runtimeShell,
-  kubectl,
-  nixosTests,
-  nix-update-script,
-
-  components ? [
-    "cmd/kubelet"
-    "cmd/kube-apiserver"
-    "cmd/kube-controller-manager"
-    "cmd/kube-proxy"
-    "cmd/kube-scheduler"
-  ],
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "kubernetes";
-  version = "1.33.3";
-
-  src = fetchFromGitHub {
-    owner = "kubernetes";
-    repo = "kubernetes";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-UZdrfQEEx0RRe4Bb4EAWcjgCCLq4CJL06HIriYuk1Io=";
-  };
-
-  vendorHash = null;
-
-  doCheck = false;
-
-  nativeBuildInputs = [
-    makeWrapper
-    which
-    rsync
-    installShellFiles
-  ];
-
-  outputs = [
-    "out"
-    "man"
-    "pause"
-  ];
-
-  patches = [ ./fixup-addonmanager-lib-path.patch ];
-
-  WHAT = lib.concatStringsSep " " (
-    [
-      "cmd/kubeadm"
-    ]
-    ++ components
-  );
-
-  buildPhase = ''
-    runHook preBuild
-    substituteInPlace "hack/update-generated-docs.sh" --replace "make" "make SHELL=${runtimeShell}"
-    patchShebangs ./hack ./cluster/addons/addon-manager
-    make "SHELL=${runtimeShell}" "WHAT=$WHAT"
-    ./hack/update-generated-docs.sh
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    for p in $WHAT; do
-      install -D _output/local/go/bin/''${p##*/} -t $out/bin
-    done
-
-    cc build/pause/linux/pause.c -o pause
-    install -D pause -t $pause/bin
-
-    rm docs/man/man1/kubectl*
-    installManPage docs/man/man1/*.[1-9]
-
-    ln -s ${kubectl}/bin/kubectl $out/bin/kubectl
-
-    # Unfortunately, kube-addons-main.sh only looks for the lib file in either the
-    # current working dir or in /opt. We have to patch this for now.
-    substitute cluster/addons/addon-manager/kube-addons-main.sh $out/bin/kube-addons \
-      --subst-var out
-
-    chmod +x $out/bin/kube-addons
-    wrapProgram $out/bin/kube-addons --set "KUBECTL_BIN" "$out/bin/kubectl"
-
-    cp cluster/addons/addon-manager/kube-addons.sh $out/bin/kube-addons-lib.sh
-
-    installShellCompletion --cmd kubeadm \
-      --bash <($out/bin/kubeadm completion bash) \
-      --zsh <($out/bin/kubeadm completion zsh)
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = nixosTests.kubernetes // {
-      inherit kubectl;
-    };
-  };
-
-  meta = {
-    description = "Production-Grade Container Scheduling and Management";
-    license = lib.licenses.asl20;
-    homepage = "https://kubernetes.io";
-    teams = [ lib.teams.kubernetes ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/networking/cluster/kubernetes/fixup-addonmanager-lib-path.patch b/pkgs/applications/networking/cluster/kubernetes/fixup-addonmanager-lib-path.patch
deleted file mode 100644
index ef2904bdcfe7..000000000000
--- a/pkgs/applications/networking/cluster/kubernetes/fixup-addonmanager-lib-path.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/cluster/addons/addon-manager/kube-addons-main.sh b/cluster/addons/addon-manager/kube-addons-main.sh
-index 849973470d1..e4fef30eaea 100755
---- a/cluster/addons/addon-manager/kube-addons-main.sh
-+++ b/cluster/addons/addon-manager/kube-addons-main.sh
-@@ -17,17 +17,7 @@
- # Import required functions. The addon manager is installed to /opt in
- # production use (see the Dockerfile)
- # Disabling shellcheck following files as the full path would be required.
--if [ -f "kube-addons.sh" ]; then
--  # shellcheck disable=SC1091
--  source "kube-addons.sh"
--elif [ -f "/opt/kube-addons.sh" ]; then
--  # shellcheck disable=SC1091
--  source "/opt/kube-addons.sh"
--else
--  # If the required source is missing, we have to fail.
--  log ERR "== Could not find kube-addons.sh (not in working directory or /opt) at $(date -Is) =="
--  exit 1
--fi
-+source "@out@/bin/kube-addons-lib.sh"
- 
- # The business logic for whether a given object should be created
- # was already enforced by salt, and /etc/kubernetes/addons is the
diff --git a/pkgs/by-name/ku/kubernetes/fixup-addonmanager-lib-path.patch b/pkgs/by-name/ku/kubernetes/fixup-addonmanager-lib-path.patch
new file mode 100644
index 000000000000..ef2904bdcfe7
--- /dev/null
+++ b/pkgs/by-name/ku/kubernetes/fixup-addonmanager-lib-path.patch
@@ -0,0 +1,23 @@
+diff --git a/cluster/addons/addon-manager/kube-addons-main.sh b/cluster/addons/addon-manager/kube-addons-main.sh
+index 849973470d1..e4fef30eaea 100755
+--- a/cluster/addons/addon-manager/kube-addons-main.sh
++++ b/cluster/addons/addon-manager/kube-addons-main.sh
+@@ -17,17 +17,7 @@
+ # Import required functions. The addon manager is installed to /opt in
+ # production use (see the Dockerfile)
+ # Disabling shellcheck following files as the full path would be required.
+-if [ -f "kube-addons.sh" ]; then
+-  # shellcheck disable=SC1091
+-  source "kube-addons.sh"
+-elif [ -f "/opt/kube-addons.sh" ]; then
+-  # shellcheck disable=SC1091
+-  source "/opt/kube-addons.sh"
+-else
+-  # If the required source is missing, we have to fail.
+-  log ERR "== Could not find kube-addons.sh (not in working directory or /opt) at $(date -Is) =="
+-  exit 1
+-fi
++source "@out@/bin/kube-addons-lib.sh"
+ 
+ # The business logic for whether a given object should be created
+ # was already enforced by salt, and /etc/kubernetes/addons is the
diff --git a/pkgs/by-name/ku/kubernetes/package.nix b/pkgs/by-name/ku/kubernetes/package.nix
new file mode 100644
index 000000000000..16d9c8b4f46b
--- /dev/null
+++ b/pkgs/by-name/ku/kubernetes/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  which,
+  makeWrapper,
+  rsync,
+  installShellFiles,
+  runtimeShell,
+  kubectl,
+  nixosTests,
+  nix-update-script,
+
+  components ? [
+    "cmd/kubelet"
+    "cmd/kube-apiserver"
+    "cmd/kube-controller-manager"
+    "cmd/kube-proxy"
+    "cmd/kube-scheduler"
+  ],
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubernetes";
+  version = "1.33.3";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes";
+    repo = "kubernetes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UZdrfQEEx0RRe4Bb4EAWcjgCCLq4CJL06HIriYuk1Io=";
+  };
+
+  vendorHash = null;
+
+  doCheck = false;
+
+  nativeBuildInputs = [
+    makeWrapper
+    which
+    rsync
+    installShellFiles
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "pause"
+  ];
+
+  patches = [ ./fixup-addonmanager-lib-path.patch ];
+
+  WHAT = lib.concatStringsSep " " (
+    [
+      "cmd/kubeadm"
+    ]
+    ++ components
+  );
+
+  buildPhase = ''
+    runHook preBuild
+    substituteInPlace "hack/update-generated-docs.sh" --replace "make" "make SHELL=${runtimeShell}"
+    patchShebangs ./hack ./cluster/addons/addon-manager
+    make "SHELL=${runtimeShell}" "WHAT=$WHAT"
+    ./hack/update-generated-docs.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    for p in $WHAT; do
+      install -D _output/local/go/bin/''${p##*/} -t $out/bin
+    done
+
+    cc build/pause/linux/pause.c -o pause
+    install -D pause -t $pause/bin
+
+    rm docs/man/man1/kubectl*
+    installManPage docs/man/man1/*.[1-9]
+
+    ln -s ${kubectl}/bin/kubectl $out/bin/kubectl
+
+    # Unfortunately, kube-addons-main.sh only looks for the lib file in either the
+    # current working dir or in /opt. We have to patch this for now.
+    substitute cluster/addons/addon-manager/kube-addons-main.sh $out/bin/kube-addons \
+      --subst-var out
+
+    chmod +x $out/bin/kube-addons
+    wrapProgram $out/bin/kube-addons --set "KUBECTL_BIN" "$out/bin/kubectl"
+
+    cp cluster/addons/addon-manager/kube-addons.sh $out/bin/kube-addons-lib.sh
+
+    installShellCompletion --cmd kubeadm \
+      --bash <($out/bin/kubeadm completion bash) \
+      --zsh <($out/bin/kubeadm completion zsh)
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = nixosTests.kubernetes // {
+      inherit kubectl;
+    };
+  };
+
+  meta = {
+    description = "Production-Grade Container Scheduling and Management";
+    license = lib.licenses.asl20;
+    homepage = "https://kubernetes.io";
+    teams = [ lib.teams.kubernetes ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index affa0ae81764..faffed8b9dc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12808,7 +12808,6 @@ with pkgs;
 
   kubeval-schema = callPackage ../applications/networking/cluster/kubeval/schema.nix { };
 
-  kubernetes = callPackage ../applications/networking/cluster/kubernetes { };
   kubectl = callPackage ../applications/networking/cluster/kubernetes/kubectl.nix { };
   kubectl-convert = kubectl.convert;
 
