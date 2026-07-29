From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-re2: init at 1.26.1
Date: Wed, 29 Jul 2026 16:21:28 +0000
Message-ID: <547135.patch.6bc7b7e472f9@nixpkgs.nixlore.dev>
In-Reply-To: <547135@nixpkgs.nixlore.dev>
References: <547135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547135/commits/6bc7b7e472f9dd1aa0e85fed2b534b9ef49e09a5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/no/node-re2/package.nix   | 49 ++++++++++++++++++++++++++
 pkgs/by-name/no/node-re2/setup-hook.sh |  4 +++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/no/node-re2/package.nix
 create mode 100644 pkgs/by-name/no/node-re2/setup-hook.sh

diff --git a/pkgs/by-name/no/node-re2/package.nix b/pkgs/by-name/no/node-re2/package.nix
new file mode 100644
index 000000000000..d7150d4a5010
--- /dev/null
+++ b/pkgs/by-name/no/node-re2/package.nix
@@ -0,0 +1,49 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "node-re2";
+  version = "1.26.1";
+
+  src = fetchFromGitHub {
+    owner = "uhop";
+    repo = "node-re2";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-076Zm5c9uCJ/OQeLTZnYgUubIL2ron+wKA1gTe3x41U=";
+  };
+
+  npmDepsHash = "sha256-QLzoOO5Mb13U1NfShuohJrqP+s1wRemwb8XRrqhKYkE=";
+
+  env.NODE_PLATFORM = with stdenv.hostPlatform.node; "${platform}-${arch}";
+
+  installPhase = ''
+    runHook preInstall
+
+    # NOTE: this uses build platform's node. Let's hope that the node ABI version is identical between platforms
+    nodeApi=$(node -e 'console.log(process.versions.modules)')
+
+    # Taken from https://github.com/uhop/install-artifact-from-github/wiki/install%E2%80%90from%E2%80%90cache#command-line-parameters
+    targetName="$NODE_PLATFORM-$nodeApi"
+
+    install -Dm755 build/Release/re2.node "$out/$targetName"
+
+    runHook postInstall
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Node.js bindings for RE2 (binary only)";
+    homepage = "https://github.com/uhop/node-re2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/no/node-re2/setup-hook.sh b/pkgs/by-name/no/node-re2/setup-hook.sh
new file mode 100644
index 000000000000..1c60eaf8d46f
--- /dev/null
+++ b/pkgs/by-name/no/node-re2/setup-hook.sh
@@ -0,0 +1,4 @@
+echo "Setting up RE2 download mirror to @out@"
+export RE2_DOWNLOAD_MIRROR=@out@
+export RE2_DOWNLOAD_SKIP_PATH="1"
+export RE2_DOWNLOAD_SKIP_VER="1"
