From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: init at 1.0.0
Date: Tue, 08 Sep 2026 20:42:06 +0000
Message-ID: <561411.patch.724c3f899b1a@nixpkgs.nixlore.dev>
In-Reply-To: <561411@nixpkgs.nixlore.dev>
References: <561411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561411/commits/724c3f899b1ab7f2d601bfa3ccc5683d8b35556b
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 73 +++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ka/kache/package.nix

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
new file mode 100644
index 000000000000..c1438cb9ef9e
--- /dev/null
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -0,0 +1,73 @@
+{
+  cacert,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kache";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
+
+  src = fetchFromGitHub {
+    owner = "kunobi-ninja";
+    repo = "kache";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kbww7mmdUAASh1sbjdoqoosSA76EALJata+Aa8SJUnE=";
+  };
+
+  cargoHash = "sha256-/qpQMj48/wp+Ui8OWpdCdqptv1ON/xLLdslVmumZhIY=";
+
+  nativeCheckInputs = [ cacert ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  cargoBuildFlags = [
+    "-p"
+    "kache"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "kache"
+    "--bins" # exclude integration tests
+  ];
+
+  checkFlags =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      # This test assumes reads update access times, which fails on noatime filesystems.
+      "--skip=unit_prune::tests::probes_whether_reads_move_an_armed_access_time"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # The tmutil xattr test shells out to /usr/bin/tmutil which isn't in the sandbox.
+      "--skip=store::tests::test_exclude_from_indexing_sets_tmutil_xattr"
+      # Nix's sandbox rejects sandbox_apply for these nested sandbox fixtures.
+      # The regular macOS CI job runs both against real allowed/denied processes.
+      "--skip=fallback::macos::tests::policy_distinguishes_denied_and_allowed_output"
+      "--skip=sandbox_preflight_bypasses_denied_server_but_keeps_allowed_server"
+    ];
+
+  doInstallCheck = true;
+
+  # planner_client / remote_backend tests bind 127.0.0.1
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isUnix ''
+    mkdir -p "$shims/bin"
+    for name in cc c++ gcc g++ clang clang++; do
+      ln -s "$out/bin/kache" "$shims/bin/$name"
+    done
+    # Let another kache on PATH recognize and skip this shim directory.
+    touch "$shims/bin/.kache-shims"
+  '';
+
+  meta = {
+    description = "Zero-copy, content-addressed build cache for Rust, C/C++ and more";
+    homepage = "https://github.com/kunobi-ninja/kache";
+    license = lib.licenses.asl20;
+    mainProgram = "kache";
+    maintainers = with lib.maintainers; [ stefanboca ];
+  };
+})
