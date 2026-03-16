From: "YutaUra" <yuuta3594@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zyouz: init at 0.2.0
Date: Mon, 16 Mar 2026 01:15:14 +0000
Message-ID: <500262.patch.823dd68025de@nixpkgs.nixlore.dev>
In-Reply-To: <500262@nixpkgs.nixlore.dev>
References: <500262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500262/commits/823dd68025dedd2a70718c4e73f9717fd40c5a8b
X-GitHub-Login: YutaUra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zy/zyouz/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zy/zyouz/package.nix

diff --git a/pkgs/by-name/zy/zyouz/package.nix b/pkgs/by-name/zy/zyouz/package.nix
new file mode 100644
index 000000000000..85c250056aa3
--- /dev/null
+++ b/pkgs/by-name/zy/zyouz/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zyouz";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "YutaUra";
+    repo = "zyouz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m8KTillhvWqIAACKL9k8iYVLyp9iXu5pl/AaCFvfuu8=";
+  };
+
+  nativeBuildInputs = [ zig ];
+
+  # Zig tests require a TTY, which is unavailable in the Nix sandbox
+  dontUseZigCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A terminal multiplexer driven by a static config file";
+    homepage = "https://github.com/YutaUra/zyouz";
+    changelog = "https://github.com/YutaUra/zyouz/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yutaura ];
+    mainProgram = "zyouz";
+    platforms = lib.platforms.unix;
+  };
+})
