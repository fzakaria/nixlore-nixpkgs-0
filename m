From: "valeninki" <84045751+valeninki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netui: init at 0.1.0
Date: Thu, 17 Sep 2026 15:06:41 +0000
Message-ID: <564249.patch.33df57da4351@nixpkgs.nixlore.dev>
In-Reply-To: <564249@nixpkgs.nixlore.dev>
References: <564249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564249/commits/33df57da4351b6b161a1cd1a89a970685da533d5
X-GitHub-Login: valeninki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netui/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ne/netui/package.nix

diff --git a/pkgs/by-name/ne/netui/package.nix b/pkgs/by-name/ne/netui/package.nix
new file mode 100644
index 000000000000..0c6dd8477f72
--- /dev/null
+++ b/pkgs/by-name/ne/netui/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "netui";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "valeninki";
+    repo = "netui";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Riyk9X5CGQWra8wJ5VQpGEUMAqi7b7ltOgnKgnM98jU=";
+  };
+
+  cargoHash = "sha256-PRXxnDgFOyG5KHxcCrB/SfJzooQfOTIeYkZ2J7pfC1g=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = {
+    description = "Lightweight TUI network manager for IWD, systemd-networkd, and systemd-resolved";
+    homepage = "https://github.com/valeninki/netui";
+    changelog = "https://github.com/valeninki/netui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ valeninki ];
+    mainProgram = "netui";
+    platforms = lib.platforms.linux;
+  };
+})
