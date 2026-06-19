From: "wheelibin" <wheelibin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qrypad: init at 1.8.3
Date: Fri, 19 Jun 2026 12:16:11 +0000
Message-ID: <533278.patch.43a10d1d9e56@nixpkgs.nixlore.dev>
In-Reply-To: <533278@nixpkgs.nixlore.dev>
References: <533278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533278/commits/43a10d1d9e56177e8d74f1eb29949464bff94fcd
X-GitHub-Login: wheelibin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrypad/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/qr/qrypad/package.nix

diff --git a/pkgs/by-name/qr/qrypad/package.nix b/pkgs/by-name/qr/qrypad/package.nix
new file mode 100644
index 000000000000..f199cecf67cd
--- /dev/null
+++ b/pkgs/by-name/qr/qrypad/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "qrypad";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "wheelibin";
+    repo = "qrypad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vr3xH4ny/Bmz90SjpznlPBckeHQCrxh2HJhORRm2NNU=";
+  };
+
+  vendorHash = "sha256-5YBBy1kp+FNJMGzuIQHBIzxo9P7u0Z2hAepkmszcevA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/wheelibin/qrypad/internal/constants.Version=${finalAttrs.version}"
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal SQL client for Postgres, MySQL and SQLite";
+    homepage = "https://github.com/wheelibin/qrypad";
+    changelog = "https://github.com/wheelibin/qrypad/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wheelibin ];
+    mainProgram = "qrypad";
+  };
+})
