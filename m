From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minimage: init at 0.1.4
Date: Fri, 16 Oct 2026 04:56:34 +0000
Message-ID: <574701.patch.efc822e1fcd2@nixpkgs.nixlore.dev>
In-Reply-To: <574701@nixpkgs.nixlore.dev>
References: <574701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574701/commits/efc822e1fcd2f0f3f0648097a98abf0dccf28042
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/minimage/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/mi/minimage/package.nix

diff --git a/pkgs/by-name/mi/minimage/package.nix b/pkgs/by-name/mi/minimage/package.nix
new file mode 100644
index 000000000000..d3f1e42f43ef
--- /dev/null
+++ b/pkgs/by-name/mi/minimage/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  cargo,
+  rustc,
+  rustPlatform,
+  fixDarwinDylibNames,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "minimage";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "lode-org";
+    repo = "minimage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8Y9UFgj7hEiXcRNpUa0cHx6aT01QomJWCvvAuBfXya0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-8NSCv17ACkQbkBnycIZ3K9mUUOWwYX4u7OMii2F2znk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  doCheck = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  mesonFlags = [ (lib.mesonBool "with_examples" false) ];
+
+  meta = {
+    description = "Minimum-image convention for periodic parallelepiped cells";
+    homepage = "https://lode-org.github.io/minimage/";
+    changelog = "https://github.com/lode-org/minimage/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
+    platforms = lib.platforms.unix;
+  };
+})
