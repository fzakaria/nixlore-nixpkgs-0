From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uutils-sed: init at 0.1.1
Date: Fri, 02 Jan 2026 09:07:56 +0000
Message-ID: <476177.patch.1759ad7b8a56@nixpkgs.nixlore.dev>
In-Reply-To: <476177@nixpkgs.nixlore.dev>
References: <476177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476177/commits/1759ad7b8a56bd4c6336ecb1825bf7d35a53019a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-sed/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-sed/package.nix

diff --git a/pkgs/by-name/uu/uutils-sed/package.nix b/pkgs/by-name/uu/uutils-sed/package.nix
new file mode 100644
index 000000000000..c89ac96235db
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-sed/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-sed";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "sed";
+    tag = finalAttrs.version;
+    hash = "sha256-y1X9nj/quBtisp+6MHFjVKFHrdFnujWTxLWNLvdrADA=";
+  };
+
+  cargoHash = "sha256-N5wwNPjOL3U4bPSONGpjmOBU31Nt/sCVth+JH3xmz/g=";
+
+  meta = {
+    changelog = "https://github.com/uutils/sed/releases/tag/${finalAttrs.version}";
+    description = "Rewrite of sed in Rust";
+    homepage = "https://github.com/uutils/sed";
+    license = lib.licenses.mit;
+    mainProgram = "sed";
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.unix;
+  };
+})
