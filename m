From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {cri-o,cri-o-unwrapped}: move to by-name
Date: Mon, 01 Jun 2026 21:43:29 +0000
Message-ID: <526886.patch.27c8b5b13e99@nixpkgs.nixlore.dev>
In-Reply-To: <526886@nixpkgs.nixlore.dev>
References: <526886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526886/commits/27c8b5b13e997b0b13121f0574ae9d820f52de5b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0945d7ed77c95b2cb3b320abe53dde496b2e5377)
---
 .../virtualization/cri-o/default.nix          | 97 -------------------
 .../virtualization/cri-o/wrapper.nix          | 59 -----------
 pkgs/by-name/cr/cri-o-unwrapped/package.nix   | 97 +++++++++++++++++++
 pkgs/by-name/cr/cri-o/package.nix             | 59 +++++++++++
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 156 insertions(+), 159 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/cri-o/default.nix
 delete mode 100644 pkgs/applications/virtualization/cri-o/wrapper.nix
 create mode 100644 pkgs/by-name/cr/cri-o-unwrapped/package.nix
 create mode 100644 pkgs/by-name/cr/cri-o/package.nix

diff --git a/pkgs/applications/virtualization/cri-o/default.nix b/pkgs/applications/virtualization/cri-o/default.nix
deleted file mode 100644
index f5e6e26b088a..000000000000
--- a/pkgs/applications/virtualization/cri-o/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  btrfs-progs,
-  buildGoModule,
-  fetchFromGitHub,
-  glibc,
-  gpgme,
-  installShellFiles,
-  libapparmor,
-  libseccomp,
-  libselinux,
-  lvm2,
-  pkg-config,
-  nixosTests,
-  go-md2man,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "cri-o";
-  version = "1.36.0";
-
-  src = fetchFromGitHub {
-    owner = "cri-o";
-    repo = "cri-o";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-I+oqb8TeI7dBX4ecmEEWNKM7EAdCfGWYv6dpz8emvuA=";
-  };
-  vendorHash = null;
-
-  doCheck = false;
-
-  outputs = [
-    "out"
-    "man"
-  ];
-  nativeBuildInputs = [
-    installShellFiles
-    go-md2man
-    pkg-config
-  ];
-
-  buildInputs = [
-    btrfs-progs
-    gpgme
-    libapparmor
-    libseccomp
-    libselinux
-    lvm2
-  ]
-  ++ lib.optionals (glibc != null) [
-    glibc
-    glibc.static
-  ];
-
-  env.BUILDTAGS = toString [
-    "apparmor"
-    "seccomp"
-    "selinux"
-    "containers_image_openpgp"
-    "containers_image_ostree_stub"
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    sed -i 's;\thack/;\tbash ./hack/;g' Makefile
-    make binaries docs BUILDTAGS="$BUILDTAGS"
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 bin/* -t $out/bin
-
-    for shell in bash fish zsh; do
-      installShellCompletion --$shell completions/$shell/*
-    done
-
-    install contrib/cni/*.conflist -Dt $out/etc/cni/net.d
-    install crictl.yaml -Dt $out/etc
-
-    installManPage docs/*.[1-9]
-    runHook postInstall
-  '';
-
-  passthru.tests = { inherit (nixosTests) cri-o; };
-
-  meta = {
-    homepage = "https://cri-o.io";
-    description = ''
-      Open Container Initiative-based implementation of the
-      Kubernetes Container Runtime Interface
-    '';
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.podman ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/virtualization/cri-o/wrapper.nix b/pkgs/applications/virtualization/cri-o/wrapper.nix
deleted file mode 100644
index 0b4bffb90528..000000000000
--- a/pkgs/applications/virtualization/cri-o/wrapper.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  cri-o-unwrapped,
-  runCommand,
-  makeWrapper,
-  lib,
-  extraPackages ? [ ],
-  runc, # Default container runtime
-  conntrack-tools,
-  crun, # Container runtime (default with cgroups v2 for podman/buildah)
-  conmon, # Container runtime monitor
-  util-linux, # nsenter
-  iptables,
-}:
-
-let
-  binPath = lib.makeBinPath (
-    [
-      runc
-      conntrack-tools
-      crun
-      conmon
-      util-linux
-      iptables
-    ]
-    ++ extraPackages
-  );
-
-in
-runCommand cri-o-unwrapped.name
-  {
-    name = "${cri-o-unwrapped.pname}-wrapper-${cri-o-unwrapped.version}";
-    inherit (cri-o-unwrapped) pname version passthru;
-
-    preferLocalBuild = true;
-
-    meta = removeAttrs cri-o-unwrapped.meta [ "outputsToInstall" ];
-
-    outputs = [
-      "out"
-      "man"
-    ];
-
-    nativeBuildInputs = [
-      makeWrapper
-    ];
-
-  }
-  ''
-    ln -s ${cri-o-unwrapped.man} $man
-
-    mkdir -p $out/bin
-    ln -s ${cri-o-unwrapped}/etc $out/etc
-    ln -s ${cri-o-unwrapped}/share $out/share
-
-    for p in ${cri-o-unwrapped}/bin/*; do
-      makeWrapper $p $out/bin/''${p##*/} \
-        --prefix PATH : ${binPath}
-    done
-  ''
diff --git a/pkgs/by-name/cr/cri-o-unwrapped/package.nix b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
new file mode 100644
index 000000000000..f5e6e26b088a
--- /dev/null
+++ b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  btrfs-progs,
+  buildGoModule,
+  fetchFromGitHub,
+  glibc,
+  gpgme,
+  installShellFiles,
+  libapparmor,
+  libseccomp,
+  libselinux,
+  lvm2,
+  pkg-config,
+  nixosTests,
+  go-md2man,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cri-o";
+  version = "1.36.0";
+
+  src = fetchFromGitHub {
+    owner = "cri-o";
+    repo = "cri-o";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I+oqb8TeI7dBX4ecmEEWNKM7EAdCfGWYv6dpz8emvuA=";
+  };
+  vendorHash = null;
+
+  doCheck = false;
+
+  outputs = [
+    "out"
+    "man"
+  ];
+  nativeBuildInputs = [
+    installShellFiles
+    go-md2man
+    pkg-config
+  ];
+
+  buildInputs = [
+    btrfs-progs
+    gpgme
+    libapparmor
+    libseccomp
+    libselinux
+    lvm2
+  ]
+  ++ lib.optionals (glibc != null) [
+    glibc
+    glibc.static
+  ];
+
+  env.BUILDTAGS = toString [
+    "apparmor"
+    "seccomp"
+    "selinux"
+    "containers_image_openpgp"
+    "containers_image_ostree_stub"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    sed -i 's;\thack/;\tbash ./hack/;g' Makefile
+    make binaries docs BUILDTAGS="$BUILDTAGS"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/* -t $out/bin
+
+    for shell in bash fish zsh; do
+      installShellCompletion --$shell completions/$shell/*
+    done
+
+    install contrib/cni/*.conflist -Dt $out/etc/cni/net.d
+    install crictl.yaml -Dt $out/etc
+
+    installManPage docs/*.[1-9]
+    runHook postInstall
+  '';
+
+  passthru.tests = { inherit (nixosTests) cri-o; };
+
+  meta = {
+    homepage = "https://cri-o.io";
+    description = ''
+      Open Container Initiative-based implementation of the
+      Kubernetes Container Runtime Interface
+    '';
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.podman ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/cr/cri-o/package.nix b/pkgs/by-name/cr/cri-o/package.nix
new file mode 100644
index 000000000000..0b4bffb90528
--- /dev/null
+++ b/pkgs/by-name/cr/cri-o/package.nix
@@ -0,0 +1,59 @@
+{
+  cri-o-unwrapped,
+  runCommand,
+  makeWrapper,
+  lib,
+  extraPackages ? [ ],
+  runc, # Default container runtime
+  conntrack-tools,
+  crun, # Container runtime (default with cgroups v2 for podman/buildah)
+  conmon, # Container runtime monitor
+  util-linux, # nsenter
+  iptables,
+}:
+
+let
+  binPath = lib.makeBinPath (
+    [
+      runc
+      conntrack-tools
+      crun
+      conmon
+      util-linux
+      iptables
+    ]
+    ++ extraPackages
+  );
+
+in
+runCommand cri-o-unwrapped.name
+  {
+    name = "${cri-o-unwrapped.pname}-wrapper-${cri-o-unwrapped.version}";
+    inherit (cri-o-unwrapped) pname version passthru;
+
+    preferLocalBuild = true;
+
+    meta = removeAttrs cri-o-unwrapped.meta [ "outputsToInstall" ];
+
+    outputs = [
+      "out"
+      "man"
+    ];
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+  }
+  ''
+    ln -s ${cri-o-unwrapped.man} $man
+
+    mkdir -p $out/bin
+    ln -s ${cri-o-unwrapped}/etc $out/etc
+    ln -s ${cri-o-unwrapped}/share $out/share
+
+    for p in ${cri-o-unwrapped}/bin/*; do
+      makeWrapper $p $out/bin/''${p##*/} \
+        --prefix PATH : ${binPath}
+    done
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17a9e7420276..64e9e62495d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10511,9 +10511,6 @@ with pkgs;
     )
       haskellPackages.bench;
 
-  cri-o = callPackage ../applications/virtualization/cri-o/wrapper.nix { };
-  cri-o-unwrapped = callPackage ../applications/virtualization/cri-o { };
-
   ### GAMES
 
   inherit (callPackages ../games/fteqw { })
