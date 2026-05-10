From: "Lorenzo Setale" <lorenzo@setale.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] schedctl: init at 1.2.1
Date: Sun, 10 May 2026 17:59:38 +0000
Message-ID: <518782.patch.dbe6a06f97b0@nixpkgs.nixlore.dev>
In-Reply-To: <518782@nixpkgs.nixlore.dev>
References: <518782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518782/commits/dbe6a06f97b0158823aebdb6143e62c568443c34
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lorenzo Setale <lorenzo@setale.me>
---
 maintainers/maintainer-list.nix      |  5 +++
 pkgs/by-name/sc/schedctl/package.nix | 49 ++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sc/schedctl/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a49317b2934c..bd668eca93cb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14477,6 +14477,11 @@
     githubId = 361496;
     name = "Nikola Knežević";
   };
+  koalalorenzo = {
+    name = "Lorenzo Setale";
+    github = "koalalorenzo";
+    githubId = 33528;
+  };
   koffydrop = {
     github = "koffydrop";
     githubId = 67888720;
diff --git a/pkgs/by-name/sc/schedctl/package.nix b/pkgs/by-name/sc/schedctl/package.nix
new file mode 100644
index 000000000000..99f53dd2d550
--- /dev/null
+++ b/pkgs/by-name/sc/schedctl/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  btrfs-progs,
+  gpgme,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "schedctl";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "schedkit";
+    repo = "schedctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5LxD4420WCdHWcz7Yb0JV+ar4gSf/xsbkeHLPdLV1eY=";
+  };
+
+  vendorHash = "sha256-LMYJlvUmGejHk/AA/k2WwoI2Gtw3rNYgsklUcK+cB40=";
+  proxyVendor = true;
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    btrfs-progs
+    gpgme
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/schedkit/schedctl/releases/tag/v${finalAttrs.version}";
+    description = "OCI-packaged eBPF sched_ext plug and play schedulers for fun and profit";
+    homepage = "https://github.com/schedkit";
+    license = lib.licenses.asl20;
+    mainProgram = "schedctl";
+    maintainers = with lib.maintainers; [
+      koalalorenzo
+    ];
+  };
+})
