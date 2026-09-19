From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libdrop: init at 9.0.0
Date: Sat, 19 Sep 2026 00:17:37 +0000
Message-ID: <564752.patch.45948dab847e@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752/commits/45948dab847ee6394e9792f041ff7501eefd1292
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native (Rust) fileshare library consumed by nordvpn-linux's cgo
bindings (github.com/NordSecurity/libdrop-go, already vendored as a
Go dependency). Version must stay in lockstep with LIBDROP_VERSION
in nordvpn-linux's lib-versions.env, hence "nixpkgs-update: no auto
update".

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 pkgs/by-name/li/libdrop/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/li/libdrop/package.nix

diff --git a/pkgs/by-name/li/libdrop/package.nix b/pkgs/by-name/li/libdrop/package.nix
new file mode 100644
index 000000000000..dff876e18e72
--- /dev/null
+++ b/pkgs/by-name/li/libdrop/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libdrop";
+  # nixpkgs-update: no auto update
+  version = "9.0.0"; # keep in sync with LIBDROP_VERSION in nordvpn-linux's lib-versions.env
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NordSecurity";
+    repo = "libdrop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SGS8RCfIM42wglKI2pBHRocuGkT/9TsyxC5ftexPZQ4=";
+  };
+
+  cargoHash = "sha256-trRj485fa/ShsIx+oyjgR1GImCG5Zw0sZz0oHkZe4iU=";
+
+  buildInputs = [ sqlite ];
+
+  env.LIBDROP_RELEASE_NAME = "v${finalAttrs.version}";
+
+  # only build the main library
+  buildAndTestSubdir = ".";
+  cargoBuildFlags = [
+    "-p"
+    "norddrop"
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$(find target -name libnorddrop.so -path '*/release/*' | head -1)" -t $out/lib
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Native fileshare library used by NordVPN's meshnet feature";
+    homepage = "https://github.com/NordSecurity/libdrop";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      different-error
+      novalkun
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
