From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uutils-util-linux: init at 0.0.1-unstable-2026-01-08
Date: Fri, 02 Jan 2026 09:07:57 +0000
Message-ID: <476177.patch.575467d4cf0e@nixpkgs.nixlore.dev>
In-Reply-To: <476177@nixpkgs.nixlore.dev>
References: <476177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476177/commits/575467d4cf0ef2518bcd0924c378581093326067
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-util-linux/package.nix | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-util-linux/package.nix

diff --git a/pkgs/by-name/uu/uutils-util-linux/package.nix b/pkgs/by-name/uu/uutils-util-linux/package.nix
new file mode 100644
index 000000000000..6a1c40e60413
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-util-linux/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  coreutils,
+  pkg-config,
+  util-linux,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-util-linux";
+  version = "0.0.1-unstable-2026-01-08";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "util-linux";
+    rev = "8f87ce4641e8040eba624ffa99b73f73f73ab373";
+    hash = "sha256-9U1vJyBEvOeesZrttSZg7vMqXSUj4eq/xtB2gRovXiA=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/by-util/test_setsid.rs \
+      --replace-fail "/usr/bin/cat" "${lib.getExe' coreutils "cat"}" \
+      --replace-fail "/usr/bin/true" "${lib.getExe' coreutils "true"}" \
+      --replace-fail "/usr/bin/false" "${lib.getExe' coreutils "false"}"
+    substituteInPlace tests/by-util/test_setpgid.rs \
+      --replace-fail "echo" "${lib.getExe' coreutils "echo"}" \
+      --replace-fail '"cut"' '"${lib.getExe' coreutils "cut"}"'
+  '';
+
+  cargoHash = "sha256-k1wIiL1DUkk9+UJX+6mgNEW+0zGNHuUTPUk8zuQFo1s=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ util-linux ];
+
+  preBuild = ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS -lsmartcols -lmount"
+  '';
+
+  checkFlags = [
+    # Operation not supported
+    "--skip=common::util::tests::test_compare_xattrs"
+    # can't run on sandbox
+    "--skip=test_last::test_display_hostname_last_column"
+    "--skip=test_last::test_last"
+    "--skip=test_last::test_limit_arg"
+    "--skip=test_last::test_since_only_shows_entries_after_time"
+    "--skip=test_last::test_timestamp_format_full"
+    "--skip=test_last::test_timestamp_format_iso"
+    "--skip=test_last::test_timestamp_format_no_time"
+    "--skip=test_last::test_timestamp_format_short"
+    "--skip=test_last::test_until_only_shows_entries_before_time"
+    "--skip=test_lscpu::test_json"
+    "--skip=test_lscpu::test_output"
+    "--skip=test_lslocks::test_column_headers"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Rust reimplementation of the util-linux project";
+    homepage = "https://github.com/uutils/util-linux";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.linux;
+  };
+})
