From: "Alyaman Massarani" <alyaman.maasarani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-auth: init at 0.2.8
Date: Fri, 01 May 2026 14:45:11 +0000
Message-ID: <515497.patch.6257084dd1f5@nixpkgs.nixlore.dev>
In-Reply-To: <515497@nixpkgs.nixlore.dev>
References: <515497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515497/commits/6257084dd1f55d25c3d8cbbd5fe704d99a767441
X-GitHub-Login: AlyamanMas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-auth/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/co/codex-auth/package.nix

diff --git a/pkgs/by-name/co/codex-auth/package.nix b/pkgs/by-name/co/codex-auth/package.nix
new file mode 100644
index 000000000000..5f89c0a78519
--- /dev/null
+++ b/pkgs/by-name/co/codex-auth/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  zigStdenv,
+  fetchFromGitHub,
+  zig_0_15,
+}:
+
+zigStdenv.mkDerivation rec {
+  __structuredAttrs = true;
+  pname = "codex-auth";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "Loongphy";
+    repo = "codex-auth";
+    rev = "v${version}";
+    hash = "sha256-J1aq5ieWkHqze4HF/7Lw+VIa+FxO7vmsXaDJc7VH+Wk=";
+  };
+
+  nativeBuildInputs = [
+    zig_0_15.hook
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "A CLI tool to switch and manage OpenAI Codex accounts";
+    homepage = "https://github.com/Loongphy/codex-auth";
+    changelog = "https://github.com/Loongphy/codex-auth/releases/tag/v${version}";
+    license = lib.licenses.mit;
+
+    maintainers = [ lib.maintainers.alyamanmas ];
+    mainProgram = "codex-auth";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+}
