From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxmf-rs: init at 0.2.0
Date: Tue, 05 May 2026 01:30:36 +0000
Message-ID: <516701.patch.cd6af1932a61@nixpkgs.nixlore.dev>
In-Reply-To: <516701@nixpkgs.nixlore.dev>
References: <516701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516701/commits/cd6af1932a614af3324ef9d4af579b837951917a
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmf-rs/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxmf-rs/package.nix

diff --git a/pkgs/by-name/lx/lxmf-rs/package.nix b/pkgs/by-name/lx/lxmf-rs/package.nix
new file mode 100644
index 000000000000..bfbff08fe0b6
--- /dev/null
+++ b/pkgs/by-name/lx/lxmf-rs/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  dbus,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lxmf-rs";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FreeTAKTeam";
+    repo = "lxmf-rs";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-2bxSBw4ISb7xOQiazrSVytvW9cW4i7azB7U8sos7+yA=";
+  };
+
+  cargoHash = "sha256-EqRL1JoAdyh46Ev8S/Ta6RsbhhaNH6dlisudpO2D1Rw=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "lxmf-cli"
+    "--bin"
+    "lxmd"
+    "--bin"
+    "reticulumd"
+  ];
+
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus.dev
+  ];
+})
