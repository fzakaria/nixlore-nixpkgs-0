From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timoni: move to by-name
Date: Thu, 24 Jul 2025 07:02:47 +0000
Message-ID: <427979.patch.ef8e51ef7a9b@nixpkgs.nixlore.dev>
In-Reply-To: <427979@nixpkgs.nixlore.dev>
References: <427979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427979/commits/ef8e51ef7a9bcbebed336f839105fd344e6004ad
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/timoni/default.nix     | 50 ----------------
 .../networking/cluster/timoni/update.sh       | 45 --------------
 pkgs/by-name/ti/timoni/package.nix            | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 59 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/timoni/default.nix
 delete mode 100755 pkgs/applications/networking/cluster/timoni/update.sh
 create mode 100644 pkgs/by-name/ti/timoni/package.nix

diff --git a/pkgs/applications/networking/cluster/timoni/default.nix b/pkgs/applications/networking/cluster/timoni/default.nix
deleted file mode 100644
index beb785f8dcfc..000000000000
--- a/pkgs/applications/networking/cluster/timoni/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "timoni";
-  version = "0.25.1";
-
-  src = fetchFromGitHub {
-    owner = "stefanprodan";
-    repo = "timoni";
-    rev = "v${version}";
-    hash = "sha256-iTVTlxMCLHTXQj3I+nDHhE5w4fDaaM7p52wuvZY2uy4=";
-  };
-
-  vendorHash = "sha256-JFJZguXpPrLbIC5lzvcOMDv5n2K7OoNXKJvWWcNOzKc=";
-
-  subPackages = [ "cmd/timoni" ];
-  nativeBuildInputs = [ installShellFiles ];
-
-  # Some tests require running Kubernetes instance
-  doCheck = false;
-
-  passthru.updateScript = ./update.sh;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.VERSION=${version}"
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd timoni \
-    --bash <($out/bin/timoni completion bash) \
-    --fish <($out/bin/timoni completion fish) \
-    --zsh <($out/bin/timoni completion zsh)
-  '';
-
-  meta = with lib; {
-    homepage = "https://timoni.sh";
-    changelog = "https://github.com/stefanprodan/timoni/releases/tag/${src.rev}";
-    description = "Package manager for Kubernetes, powered by CUE and inspired by Helm";
-    mainProgram = "timoni";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ votava ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
deleted file mode 100755
index 10e4814f46ae..000000000000
--- a/pkgs/applications/networking/cluster/timoni/update.sh
+++ /dev/null
@@ -1,45 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix jq
-set -euo pipefail
-
-PKG_DIR=$(dirname "${BASH_SOURCE[@]}")
-FILE="$PKG_DIR/default.nix"
-NIXPKGS_ROOT=$(cd $PKG_DIR && git rev-parse --show-toplevel)
-ATTR="timoni"
-
-PREV_VERSION=$(nix eval --raw -f $NIXPKGS_ROOT/default.nix $ATTR.version)
-LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --silent https://api.github.com/repos/stefanprodan/timoni/releases/latest | jq -r '.tag_name')
-NEXT_VERSION=$(echo ${LATEST_TAG} | sed 's/^v//')
-
-# update version
-sed -i "s|$PREV_VERSION|$NEXT_VERSION|" "$FILE"
-
-# update hash
-PREV_HASH=$(nix eval --raw -f $NIXPKGS_ROOT/default.nix $ATTR.src.outputHash)
-NEXT_HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --unpack --type sha256 $(nix eval --raw -f $NIXPKGS_ROOT/default.nix $ATTR.src.url)))
-sed -i "s|$PREV_HASH|$NEXT_HASH|" "$FILE"
-
-# update vendor hash
-PREV_VENDOR_HASH=$(nix eval --raw -f $NIXPKGS_ROOT/default.nix $ATTR.vendorHash)
-EMPTY_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
-sed -i "s|$PREV_VENDOR_HASH|$EMPTY_HASH|" "$FILE"
-
-set +e
-NEXT_VENDOR_HASH=$(nix-build $NIXPKGS_ROOT --no-out-link -A $ATTR 2>&1 | grep "got:" | cut -d':' -f2 | sed 's| ||g')
-set -e
-
-if [ -z "${NEXT_VENDOR_HASH:-}" ]; then
-    echo "Update failed. NEXT_VENDOR_HASH is empty." >&2
-    exit 1
-fi
-
-sed -i "s|$EMPTY_HASH|$NEXT_VENDOR_HASH|" "$FILE"
-
-cat <<EOF
-[{
-    "attrPath": "$ATTR",
-    "oldVersion": "$PREV_VERSION",
-    "newVersion": "$NEXT_VERSION",
-    "files": ["$PWD/default.nix.nix"]
-}]
-EOF
diff --git a/pkgs/by-name/ti/timoni/package.nix b/pkgs/by-name/ti/timoni/package.nix
new file mode 100644
index 000000000000..98bdda4b15c2
--- /dev/null
+++ b/pkgs/by-name/ti/timoni/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "timoni";
+  version = "0.25.1";
+
+  src = fetchFromGitHub {
+    owner = "stefanprodan";
+    repo = "timoni";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iTVTlxMCLHTXQj3I+nDHhE5w4fDaaM7p52wuvZY2uy4=";
+  };
+
+  vendorHash = "sha256-JFJZguXpPrLbIC5lzvcOMDv5n2K7OoNXKJvWWcNOzKc=";
+
+  subPackages = [ "cmd/timoni" ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Some tests require running Kubernetes instance
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-X main.VERSION=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd timoni \
+    --bash <($out/bin/timoni completion bash) \
+    --fish <($out/bin/timoni completion fish) \
+    --zsh <($out/bin/timoni completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://timoni.sh";
+    changelog = "https://github.com/stefanprodan/timoni/releases/tag/v${finalAttrs.version}";
+    description = "Package manager for Kubernetes, powered by CUE and inspired by Helm";
+    mainProgram = "timoni";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ votava ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5929c845e691..b320fd2ce014 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12890,8 +12890,6 @@ with pkgs;
 
   kup = libsForQt5.callPackage ../applications/misc/kup { };
 
-  timoni = callPackage ../applications/networking/cluster/timoni { };
-
   kvirc = libsForQt5.callPackage ../applications/networking/irc/kvirc { };
 
   ladspaH = callPackage ../applications/audio/ladspa-sdk/ladspah.nix { };
