From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 13:01:01 +0000
Message-ID: <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
In-Reply-To: <568656@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656/commits/08d6c0da3f9a87ea79f87f02e737ef36ffe372b0
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrade/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/co/comrade/package.nix

diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
new file mode 100644
index 000000000000..2bd5fb22797c
--- /dev/null
+++ b/pkgs/by-name/co/comrade/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  ninja,
+  pkg-config,
+  libssh,
+  openssl,
+  libjuice,
+  kcp,
+  libdht,
+  nix-update-script,
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "comrade";
+  version = "0.2.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dangowrt";
+    repo = "comrade";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RDjjruOY5ootz5MMlIjIOaG6hngIx51mf40veADeERE=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    libssh
+    openssl
+    libjuice
+    kcp
+    libdht
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    # Configure tries to download a list of active STUN servers
+    # so we make it fallback to 3 hardcoded servers
+    (lib.cmakeBool "COMRADE_STUN_FALLBACK" true)
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Serverless peer-to-peer terminal sharing with tmate-like semantics";
+    homepage = "https://comrade.makrotopia.org/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+    mainProgram = "comrade";
+  };
+})
