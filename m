From: "Jb" <42501418+MachXNU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbeehive: init at 0.6.0
Date: Wed, 03 Jun 2026 08:50:46 +0000
Message-ID: <527482.patch.8dfd8321b8fa@nixpkgs.nixlore.dev>
In-Reply-To: <527482@nixpkgs.nixlore.dev>
References: <527482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527482/commits/8dfd8321b8fa628558d6ed70c2940c0c77b910be
X-GitHub-Login: MachXNU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbeehive/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/us/usbeehive/package.nix

diff --git a/pkgs/by-name/us/usbeehive/package.nix b/pkgs/by-name/us/usbeehive/package.nix
new file mode 100644
index 000000000000..5e6ccc1785bd
--- /dev/null
+++ b/pkgs/by-name/us/usbeehive/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "usbeehive";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "abrauchli";
+    repo = "usbeehive";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OQtAZnoQOQWlMY51JoaGDPHXjYtwHXu4cnzuEzcblWU=";
+  };
+
+  cargoHash = "sha256-wiIc7ofX57nL2931P/tIom3SibmuuFqShXG4r/FKzEA=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  passthru.tests.dbus = rustPlatform.buildRustPackage {
+    pname = "usbeehive-dbus-test";
+    inherit (finalAttrs) version src cargoHash;
+
+    cargoBuildNoDefaultFeatures = true;
+    cargoBuildFeatures = [ "dbus" ];
+
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ udev ];
+
+    doCheck = true;
+
+  };
+
+  meta = {
+    description = "Inspect USB-C cables and devices on Linux";
+    homepage = "https://github.com/abrauchli/usbeehive";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "usbeehive";
+    maintainers = with lib.maintainers; [ mach ];
+  };
+})
