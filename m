From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tau-tower: init at 0.2.3
Date: Tue, 16 Jun 2026 08:30:14 +0000
Message-ID: <532232.patch.7f37a113426b@nixpkgs.nixlore.dev>
In-Reply-To: <532232@nixpkgs.nixlore.dev>
References: <532232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532232/commits/7f37a113426b0966b437a8b196efd863a804dd59
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tau-tower/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ta/tau-tower/package.nix

diff --git a/pkgs/by-name/ta/tau-tower/package.nix b/pkgs/by-name/ta/tau-tower/package.nix
new file mode 100644
index 000000000000..8aae671f4cec
--- /dev/null
+++ b/pkgs/by-name/ta/tau-tower/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  perl,
+  pkg-config,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tau-tower";
+  version = "0.2.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tau-org";
+    repo = "tau-tower";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vbUR2ZfnomUkWdz2xdFReR6B0lzz4dKM88RonAWu994=";
+  };
+
+  cargoHash = "sha256-Qv97FTiccfQSBI2OBfl31p3oF/JCL/+UXkK+owuByDY=";
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Webradio server - broadcasts audio source to clients";
+    homepage = "https://github.com/tau-org/tau-tower";
+    mainProgram = "tau-tower";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
