From: "vokin" <blud@chud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pesde: init at 0.7.3
Date: Wed, 22 Apr 2026 07:23:58 +0000
Message-ID: <512280.patch.1021584703a5@nixpkgs.nixlore.dev>
In-Reply-To: <512280@nixpkgs.nixlore.dev>
References: <512280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512280/commits/1021584703a5f6231b0d2a9eb0eac6214f031773
X-GitHub-Login: vokinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pesde/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pe/pesde/package.nix

diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
new file mode 100644
index 000000000000..8a40ec39b732
--- /dev/null
+++ b/pkgs/by-name/pe/pesde/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  dbus,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "pesde";
+  version = "0.7.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pesde-pkg";
+    repo = "pesde";
+    rev = "e57b4c2db9eaf295c8af998212f427ea039ed46e";
+    hash = "sha256-+8SneWw3UQwXg1IV1zn0OM1ySAJpcvMqyoQd7eYAarE=";
+  };
+
+  cargoHash = "sha256-1k7bmH4ocF9JK15C7YonCmwDKVh639Nropuzm62roDA=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    dbus
+  ];
+  buildFeatures = [ "bin" ];
+
+  meta = {
+    description = "Package manager for the Luau programming language, supporting multiple runtimes including Roblox and Lune.";
+    homepage = "https://github.com/pesde-pkg/pesde";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vokinn ];
+    mainProgram = "pesde";
+  };
+}
