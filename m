From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-olde: init at 0.2.3
Date: Thu, 19 Feb 2026 22:33:23 +0000
Message-ID: <492280.patch.ae458f703c8b@nixpkgs.nixlore.dev>
In-Reply-To: <492280@nixpkgs.nixlore.dev>
References: <492280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492280/commits/ae458f703c8bc3f840e3a301f503e54f5e44493c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-olde/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-olde/package.nix

diff --git a/pkgs/by-name/ni/nix-olde/package.nix b/pkgs/by-name/ni/nix-olde/package.nix
new file mode 100644
index 000000000000..4f206e138da4
--- /dev/null
+++ b/pkgs/by-name/ni/nix-olde/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-olde";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "trofi";
+    repo = "nix-olde";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q5M9/tW5Kz4ILm0MKhx540iPrFaH5Y5gQawZ13l2hg0=";
+  };
+
+  cargoHash = "sha256-jCaDTLF3U3Ov1EBsoz27UlA2KYXnDTD9GRcj0isueNQ=";
+
+  meta = {
+    description = "Show details about outdated packages in your NixOS system";
+    homepage = "https://github.com/trofi/nix-olde";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qweered ];
+    mainProgram = "nix-olde";
+  };
+})
