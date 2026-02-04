From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sequoia-octopus-librnp: init at 1.11.1
Date: Wed, 04 Feb 2026 23:15:30 +0000
Message-ID: <487070.patch.594b524bc1ff@nixpkgs.nixlore.dev>
In-Reply-To: <487070@nixpkgs.nixlore.dev>
References: <487070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487070/commits/594b524bc1ff766fd4310aed58ab9834e8ec18a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alterntive librnp implementation for Thunderbird based on Sequoia.
---
 .../se/sequoia-octopus-librnp/package.nix     | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/se/sequoia-octopus-librnp/package.nix

diff --git a/pkgs/by-name/se/sequoia-octopus-librnp/package.nix b/pkgs/by-name/se/sequoia-octopus-librnp/package.nix
new file mode 100644
index 000000000000..c5b466889b96
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-octopus-librnp/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  bzip2,
+  libgit2,
+  nettle,
+  openssl,
+  sqlite,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sequoia-octopus-librnp";
+  version = "1.11.1";
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-octopus-librnp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D10Nt+fV/zGt5YBEBoFI3z0TbLSnRWgzTO+MmLtfQe0=";
+  };
+
+  cargoHash = "sha256-o+3urC4k1gjfm35027KABAotV5HrBp6qJUNPM5kM8Vs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    bzip2
+    libgit2
+    nettle
+    openssl
+    sqlite
+    zlib
+  ];
+
+  meta = {
+    description = "";
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-octopus-librnp";
+    changelog = "https://gitlab.com/sequoia-pgp/sequoia-octopus-librnp/-/blob/${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.lgpl2Only;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
