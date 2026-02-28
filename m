From: "asimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-diagrams: init at 0.9.0
Date: Sat, 28 Feb 2026 15:22:47 +0000
Message-ID: <495231.patch.13061f1371c6@nixpkgs.nixlore.dev>
In-Reply-To: <495231@nixpkgs.nixlore.dev>
References: <495231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495231/commits/13061f1371c6249923122260fbdb320ecbdc15a3
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-diagrams/package.nix | 68 +++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ku/kube-diagrams/package.nix

diff --git a/pkgs/by-name/ku/kube-diagrams/package.nix b/pkgs/by-name/ku/kube-diagrams/package.nix
new file mode 100644
index 000000000000..d409842f9ee7
--- /dev/null
+++ b/pkgs/by-name/ku/kube-diagrams/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  bashNonInteractive,
+  fetchFromGitHub,
+  kubectl,
+  kubernetes-helm,
+  makeWrapper,
+  python3,
+  stdenv,
+}:
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.pyyaml
+    ps.diagrams
+    ps.pygraphviz
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kube-diagrams";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "philippemerle";
+    repo = "KubeDiagrams";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jlJgO10oJ4TFRPIWFVoMMi3jmt/LKVmaSILgZSon/jU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    bashNonInteractive
+    pythonEnv
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/kube-diagrams $out/bin
+    cp -r bin/* $out/share/kube-diagrams/
+    for prog in kube-diagrams helm-diagrams kubectl-diagrams; do
+      chmod +x $out/share/kube-diagrams/$prog
+      ln -s $out/share/kube-diagrams/$prog $out/bin/$prog
+    done
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/share/kube-diagrams/helm-diagrams \
+      --prefix PATH : $out/bin:${lib.makeBinPath [ kubernetes-helm ]}
+    wrapProgram $out/share/kube-diagrams/kubectl-diagrams \
+      --prefix PATH : $out/bin:${lib.makeBinPath [ kubectl ]}
+  '';
+
+  meta = {
+    changelog = "https://github.com/philippemerle/KubeDiagrams/releases/tag/v${finalAttrs.version}";
+    description = "Generate Kubernetes architecture diagrams from Kubernetes manifest files, kustomization files, Helm charts, helmfiles, and actual cluster state";
+    homepage = "https://kubediagrams.lille.inria.fr";
+    license = lib.licenses.asl20;
+    mainProgram = "kube-diagrams";
+    maintainers = with lib.maintainers; [ allsimon ];
+    platforms = lib.platforms.all;
+  };
+})
