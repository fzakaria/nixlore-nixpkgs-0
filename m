From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tattoy: init at 0.1.7
Date: Sun, 27 Jul 2025 12:30:38 +0000
Message-ID: <428828.patch.f8899e00ce89@nixpkgs.nixlore.dev>
In-Reply-To: <428828@nixpkgs.nixlore.dev>
References: <428828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428828/commits/f8899e00ce8952fbbf87da46450341871a38bf4c
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tattoy/package.nix | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ta/tattoy/package.nix

diff --git a/pkgs/by-name/ta/tattoy/package.nix b/pkgs/by-name/ta/tattoy/package.nix
new file mode 100644
index 000000000000..1738d66ced11
--- /dev/null
+++ b/pkgs/by-name/ta/tattoy/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libxcb,
+  dbus,
+  bash,
+  procps,
+  nano,
+  watch,
+}:
+
+rustPlatform.buildRustPackage (attrs: {
+  pname = "tattoy";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "tattoy-org";
+    repo = "tattoy";
+    tag = "tattoy-v${attrs.version}";
+    hash = "sha256-44rXygZVbwwC/jOB69iHydsjYr/WeVU4Eky3BPqJzyc=";
+  };
+
+  cargoHash = "sha256-DJyml8J9XXKD2t1dQz+OrVDFcq6PLMoDlhiLo86D3CM=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    libxcb
+  ];
+
+  nativeCheckInputs = [
+    bash
+    nano
+    procps
+    watch
+  ];
+
+  checkFlags = [
+    # e2e tests currently fail
+    # see https://github.com/tattoy-org/tattoy/pull/104/files for discussion
+    # re-enable after PR merged
+    "--skip e2e"
+    "--skip gpu"
+  ];
+
+  useNextest = true;
+
+  meta = {
+    description = "Text-based compositor for modern terminals";
+    homepage = "https://github.com/tattoy-org/tattoy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      DieracDelta
+    ];
+    mainProgram = "tattoy";
+    platforms = lib.platforms.unix;
+  };
+})
