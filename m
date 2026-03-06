From: "filip2cz" <filip@fkomarek.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmaze: init at 1.18.0
Date: Fri, 06 Mar 2026 00:51:57 +0000
Message-ID: <497038.patch.dddf4d6a376b@nixpkgs.nixlore.dev>
In-Reply-To: <497038@nixpkgs.nixlore.dev>
References: <497038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497038/commits/dddf4d6a376b3944611b0ffce9f5de348d3acfa6
X-GitHub-Login: filip2cz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmaze/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmaze/package.nix

diff --git a/pkgs/by-name/tm/tmaze/package.nix b/pkgs/by-name/tm/tmaze/package.nix
new file mode 100644
index 000000000000..d2233a7fdbaf
--- /dev/null
+++ b/pkgs/by-name/tm/tmaze/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tmaze";
+  version = "1.18.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ur-fault";
+    repo = "TMaze";
+    tag = version;
+    hash = "sha256-JB3ZFoC659TNaxoMWmzFFyvzdQZwmBDdsJHz79nRyn8=";
+  };
+
+  cargoHash = "sha256-srxk7+xAktUIkjve9aAruRdHqrglRlNjY+8S720w/M4=";
+
+  # Upstream broke examples compilation in 1.18.0 due to API changes
+  doCheck = false;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ alsa-lib ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple multiplatform maze solving game for terminal";
+    homepage = "https://github.com/ur-fault/TMaze";
+    license = lib.licenses.unfree // {
+      fullName = "Komarek's public license v1";
+      url = "https://github.com/ur-fault/TMaze/blob/master/LICENSE";
+    };
+    maintainers = with lib.maintainers; [
+      fkomarek
+    ];
+    mainProgram = "tmaze";
+  };
+}
