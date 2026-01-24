From: "Ladas552" <l.tokshalov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] norgolith: init at 0.3.1
Date: Sat, 24 Jan 2026 12:43:40 +0000
Message-ID: <483351.patch.355aa1c28ec1@nixpkgs.nixlore.dev>
In-Reply-To: <483351@nixpkgs.nixlore.dev>
References: <483351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483351/commits/355aa1c28ec13e3bf8e18de2bd8055c85f096713
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norgolith/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/no/norgolith/package.nix

diff --git a/pkgs/by-name/no/norgolith/package.nix b/pkgs/by-name/no/norgolith/package.nix
new file mode 100644
index 000000000000..2163555e2f77
--- /dev/null
+++ b/pkgs/by-name/no/norgolith/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  openssl,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "norgolith";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "NTBBloodbath";
+    repo = "norgolith";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n9Obf2PoTQ8EyxF/i5YU9/AlN9IizWYW/sG89Z8qp1k=";
+  };
+
+  cargoHash = "sha256-1DOys3N42jlC/tc5D0Ixg+yXV/RRMIi4qcXzUwpl7XQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  useNextest = true;
+
+  env = {
+    LIBGIT2_NO_VENDOR = true;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "The monolithic Norg static site generator built with Rust";
+    homepage = "https://norgolith.amartin.beer";
+    changelog = "https://github.com/NTBBloodbath/norgolith/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Ladas552 ];
+    mainProgram = "lith";
+  };
+})
