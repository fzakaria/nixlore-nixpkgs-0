From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bk_rom_compressor: init at 0-unstable-2024-09-08
Date: Sun, 25 Jan 2026 17:16:11 +0000
Message-ID: <483692.patch.f11d11980ee4@nixpkgs.nixlore.dev>
In-Reply-To: <483692@nixpkgs.nixlore.dev>
References: <483692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483692/commits/f11d11980ee47422ae11914a935a6cf542ed4670
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bk/bk_rom_compressor/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/bk/bk_rom_compressor/package.nix

diff --git a/pkgs/by-name/bk/bk_rom_compressor/package.nix b/pkgs/by-name/bk/bk_rom_compressor/package.nix
new file mode 100644
index 000000000000..6891bed5e484
--- /dev/null
+++ b/pkgs/by-name/bk/bk_rom_compressor/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  rarezip,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "bk_rom_compressor";
+  version = "0-unstable-2024-09-08";
+
+  src = fetchFromGitHub {
+    owner = "MittenzHugg";
+    repo = "bk_rom_compressor";
+    rev = "272180b527b01c0023dc2ab02bdfdfd373670906";
+    hash = "sha256-lnmnoomJTy8lAjoUjXvkXWFnf9LGtAGcD4WNFTDkiPk=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    rarezip
+  ];
+
+  cargoHash = "sha256-JxK2S0JTBepT8nTTlBsZlS9+NvL+/rIRPmreX1Kmat4=";
+
+  meta = {
+    description = "Banjo-Kazooie rom compressor/decompressor";
+    homepage = "https://github.com/MittenzHugg/bk_rom_compressor";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ qubitnano ];
+  };
+}
