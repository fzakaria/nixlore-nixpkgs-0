From: "Nintron" <nintron@sent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quai-cli-wallet: init at 1.0.1
Date: Thu, 22 Jan 2026 23:42:42 +0000
Message-ID: <482850.patch.b57315cda0e4@nixpkgs.nixlore.dev>
In-Reply-To: <482850@nixpkgs.nixlore.dev>
References: <482850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482850/commits/b57315cda0e4fdd6f0f638575948ce1f44169a96
X-GitHub-Login: Nintron27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quai-cli-wallet/package.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/qu/quai-cli-wallet/package.nix

diff --git a/pkgs/by-name/qu/quai-cli-wallet/package.nix b/pkgs/by-name/qu/quai-cli-wallet/package.nix
new file mode 100644
index 000000000000..9eddb0e03bcf
--- /dev/null
+++ b/pkgs/by-name/qu/quai-cli-wallet/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "quai-cli-wallet";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "dominant-strategies";
+    repo = "quai-cli-wallet";
+    tag = version;
+    hash = "sha256-yjchqrwjMNjp9+qBgAJqvrA0BMtHMkeKA04ZSY9Mawc=";
+  };
+
+  npmDepsHash = "sha256-tmnc9TDfyj3OP9buWEJH02/Erg+6vELgLinDs9jtcb0=";
+
+  meta = {
+    description = "A command-line wallet for Quai Network";
+    mainProgram = "quai-cli-wallet";
+    homepage = "https://github.com/dominant-strategies/quai-cli-wallet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nintron ];
+  };
+}
