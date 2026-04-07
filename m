From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kuma: migrate to by-name, preserve isFull override
Date: Tue, 07 Apr 2026 14:48:36 +0000
Message-ID: <507629.patch.64df085b2091@nixpkgs.nixlore.dev>
In-Reply-To: <507629@nixpkgs.nixlore.dev>
References: <507629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507629/commits/64df085b20918d1ed3d09641a29bc30c4094c66f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kuma/default.nix       | 75 -------------------
 pkgs/by-name/ku/kuma/package.nix              | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 75 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kuma/default.nix
 create mode 100644 pkgs/by-name/ku/kuma/package.nix

diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
deleted file mode 100644
index a2d3ff4d459e..000000000000
--- a/pkgs/applications/networking/cluster/kuma/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildGoModule,
-  coredns,
-  installShellFiles,
-  isFull ? false,
-  enableGateway ? false,
-  pname ? "kuma",
-  components ? lib.optionals isFull [
-    "kumactl"
-    "kuma-cp"
-    "kuma-dp"
-  ],
-}:
-
-buildGoModule rec {
-  inherit pname;
-  version = "2.12.3";
-  tags = lib.optionals enableGateway [ "gateway" ];
-
-  src = fetchFromGitHub {
-    owner = "kumahq";
-    repo = "kuma";
-    tag = version;
-    hash = "sha256-C/q3fCcMMnqjXeoO/t/YOKHLq8HDNfF+x75nCcjwwvE=";
-  };
-
-  vendorHash = "sha256-KgZYKopW+FOdwBIGxa2RLiEbefZ/1vAhcsWtcYhgdFs=";
-
-  # no test files
-  doCheck = false;
-
-  nativeBuildInputs = [ installShellFiles ] ++ lib.optionals isFull [ coredns ];
-
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
-  subPackages = map (p: "app/" + p) components;
-
-  postInstall =
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
-      lib.concatMapStringsSep "\n" (p: ''
-        installShellCompletion --cmd ${p} \
-          --bash <($out/bin/${p} completion bash) \
-          --fish <($out/bin/${p} completion fish) \
-          --zsh <($out/bin/${p} completion zsh)
-      '') components
-    )
-    + lib.optionalString isFull ''
-      ln -sLf ${coredns}/bin/coredns $out/bin
-    '';
-
-  ldflags =
-    let
-      prefix = "github.com/kumahq/kuma/pkg/version";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${prefix}.version=${version}"
-      "-X ${prefix}.gitTag=${version}"
-      "-X ${prefix}.gitCommit=${version}"
-      "-X ${prefix}.buildDate=${version}"
-    ];
-
-  meta = {
-    description = "Service mesh controller";
-    homepage = "https://kuma.io/";
-    changelog = "https://github.com/kumahq/kuma/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/by-name/ku/kuma/package.nix b/pkgs/by-name/ku/kuma/package.nix
new file mode 100644
index 000000000000..38458ff7813a
--- /dev/null
+++ b/pkgs/by-name/ku/kuma/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  coredns,
+  installShellFiles,
+  isFull ? true,
+  enableGateway ? false,
+  pname ? "kuma",
+  components ? lib.optionals isFull [
+    "kumactl"
+    "kuma-cp"
+    "kuma-dp"
+  ],
+}:
+
+buildGoModule rec {
+  inherit pname;
+  version = "2.12.3";
+  tags = lib.optionals enableGateway [ "gateway" ];
+
+  src = fetchFromGitHub {
+    owner = "kumahq";
+    repo = "kuma";
+    tag = version;
+    hash = "sha256-C/q3fCcMMnqjXeoO/t/YOKHLq8HDNfF+x75nCcjwwvE=";
+  };
+
+  vendorHash = "sha256-KgZYKopW+FOdwBIGxa2RLiEbefZ/1vAhcsWtcYhgdFs=";
+
+  # no test files
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optionals isFull [ coredns ];
+
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  subPackages = map (p: "app/" + p) components;
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
+      lib.concatMapStringsSep "\n" (p: ''
+        installShellCompletion --cmd ${p} \
+          --bash <($out/bin/${p} completion bash) \
+          --fish <($out/bin/${p} completion fish) \
+          --zsh <($out/bin/${p} completion zsh)
+      '') components
+    )
+    + lib.optionalString isFull ''
+      ln -sLf ${coredns}/bin/coredns $out/bin
+    '';
+
+  ldflags =
+    let
+      prefix = "github.com/kumahq/kuma/pkg/version";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${prefix}.version=${version}"
+      "-X ${prefix}.gitTag=${version}"
+      "-X ${prefix}.gitCommit=${version}"
+      "-X ${prefix}.buildDate=${version}"
+    ];
+
+  meta = {
+    description = "Service mesh controller";
+    homepage = "https://kuma.io/";
+    changelog = "https://github.com/kumahq/kuma/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4240a5f43969..bf76d05630dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9605,7 +9605,6 @@ with pkgs;
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
 
-  kuma = callPackage ../applications/networking/cluster/kuma { isFull = true; };
   kuma-experimental = callPackage ../applications/networking/cluster/kuma {
     isFull = true;
     enableGateway = true;
