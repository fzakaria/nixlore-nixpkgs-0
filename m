From: "Martijn Saelens" <martijn.saelens@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ski-lint: init at 0.3.2
Date: Tue, 20 Oct 2026 09:29:35 +0000
Message-ID: <576311.patch.7bcb0f4fb75a@nixpkgs.nixlore.dev>
In-Reply-To: <576311@nixpkgs.nixlore.dev>
References: <576311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576311/commits/7bcb0f4fb75a77d604fac8cca02c3afe07300791
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/ski-lint/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sk/ski-lint/package.nix

diff --git a/pkgs/by-name/sk/ski-lint/package.nix b/pkgs/by-name/sk/ski-lint/package.nix
new file mode 100644
index 000000000000..5ba51768f3be
--- /dev/null
+++ b/pkgs/by-name/sk/ski-lint/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ski-lint";
+  version = "0.3.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "svdimchenko";
+    repo = "ski-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D2jFGpHOP4RvaDE72Dj3aGFppILCqMA/FUeFi93TEAc=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    chardet
+    omegaconf
+  ];
+
+  pythonImportsCheck = [ "ski_lint" ];
+
+  meta = {
+    description = "A pre-commit hook, that enforces ASCII content.";
+    mainProgram = "ski-lint";
+    homepage = "https://github.com/svdimchenko/ski-lint";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.MartenBE
+    ];
+  };
+})
