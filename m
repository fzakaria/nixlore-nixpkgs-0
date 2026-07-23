From: "vmfunc" <celeste@collar.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plume: init at 0-unstable-2026-07-23
Date: Thu, 23 Jul 2026 22:59:09 +0000
Message-ID: <545063.patch.9346d83c71a3@nixpkgs.nixlore.dev>
In-Reply-To: <545063@nixpkgs.nixlore.dev>
References: <545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545063/commits/9346d83c71a30b3ac16f15a3df7138ea1f38deb7
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plume/package.nix | 85 +++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/pl/plume/package.nix

diff --git a/pkgs/by-name/pl/plume/package.nix b/pkgs/by-name/pl/plume/package.nix
new file mode 100644
index 000000000000..5800b71a4285
--- /dev/null
+++ b/pkgs/by-name/pl/plume/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  scdoc,
+  ftxui,
+  curl,
+  sqlite,
+  nlohmann_json,
+  tomlplusplus,
+  luajit,
+  sol2,
+  tree-sitter,
+  chafa,
+  spdlog,
+  doctest,
+  stb,
+  libsecret,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plume";
+  version = "0-unstable-2026-07-23";
+
+  src = fetchFromGitHub {
+    owner = "vmfunc";
+    repo = "plume";
+    rev = "bdf4c095fab7aa7c8972ebe5f6f8248e9e5e5f61";
+    hash = "sha256-gRDxeZMS8uam7D3RPt/CagStZ4E93JYCSTd5bLpgBjg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    scdoc
+  ];
+
+  buildInputs = [
+    ftxui
+    curl
+    sqlite
+    nlohmann_json
+    tomlplusplus
+    luajit
+    sol2
+    tree-sitter
+    chafa
+    spdlog
+    doctest
+    stb
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "PLUME_VERSION" finalAttrs.version)
+    # -Werror is fragile across compiler versions; upstream keeps it on for dev.
+    (lib.cmakeBool "PLUME_WERROR" false)
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(0-unstable-.*)"
+    ];
+  };
+
+  meta = {
+    description = "Terminal client for language models with a weaveable conversation tree";
+    homepage = "https://github.com/vmfunc/plume";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vmfunc ];
+    mainProgram = "plume";
+    platforms = lib.platforms.unix;
+  };
+})
