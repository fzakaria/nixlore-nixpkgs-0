From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxmf-rs: init at 0.2.0
Date: Sun, 07 Jun 2026 10:52:42 +0000
Message-ID: <529099.patch.2fff4431fe49@nixpkgs.nixlore.dev>
In-Reply-To: <529099@nixpkgs.nixlore.dev>
References: <529099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529099/commits/2fff4431fe493a6755cad35152de3502b79f51cb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmf-rs/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxmf-rs/package.nix

diff --git a/pkgs/by-name/lx/lxmf-rs/package.nix b/pkgs/by-name/lx/lxmf-rs/package.nix
new file mode 100644
index 000000000000..edca89a9223a
--- /dev/null
+++ b/pkgs/by-name/lx/lxmf-rs/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  dbus,
+  sqlite,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lxmf-rs";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FreeTAKTeam";
+    repo = "LXMF-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2bxSBw4ISb7xOQiazrSVytvW9cW4i7azB7U8sos7+yA=";
+  };
+
+  cargoHash = "sha256-EqRL1JoAdyh46Ev8S/Ta6RsbhhaNH6dlisudpO2D1Rw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    bzip2
+    dbus
+    sqlite
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # assertion failed: matches
+    "--skip=transport::announce_limits::tests::held_announces_evict_worst_entry_when_capacity_is_reached"
+    "--skip=transport::announce_limits::tests::held_announces_release_lowest_hops_first"
+    "--skip=transport::announce_limits::tests::ingress_limiting_is_scoped_per_interface"
+    # multicast listener expected to see the Broadcast tx within 500ms
+    "--skip=broadcast_tx_reaches_multicast_listeners"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Full port of Reticulum and LXMF to Rust with added SDK";
+    homepage = "https://github.com/FreeTAKTeam/LXMF-rs";
+    changelog = "https://github.com/FreeTAKTeam/LXMF-rs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "lxmf-rs";
+  };
+})
