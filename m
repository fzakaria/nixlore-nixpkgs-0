From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc2dash: init at 3.1.0
Date: Mon, 06 Jul 2026 21:13:12 +0000
Message-ID: <539078.patch.12590903438d@nixpkgs.nixlore.dev>
In-Reply-To: <539078@nixpkgs.nixlore.dev>
References: <539078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539078/commits/12590903438dfcabf8dbe284f8815713d89e5ce0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doc2dash/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/do/doc2dash/package.nix

diff --git a/pkgs/by-name/do/doc2dash/package.nix b/pkgs/by-name/do/doc2dash/package.nix
new file mode 100644
index 000000000000..fb5609690a05
--- /dev/null
+++ b/pkgs/by-name/do/doc2dash/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "doc2dash";
+  version = "3.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hynek";
+    repo = "doc2dash";
+    tag = finalAttrs.version;
+    hash = "sha256-u6K+BDc9tUxq4kCekTaqQLtNN/OLVc3rh14sVSfPtoQ=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+    hatch-fancy-pypi-readme
+  ];
+
+  dependencies = with python3Packages; [
+    attrs
+    beautifulsoup4
+    click
+    rich
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/hynek/doc2dash/releases/tag/${finalAttrs.src.tag}";
+    description = "Create docsets for Dash.app-compatible API browsers";
+    homepage = "https://doc2dash.hynek.me";
+    license = with lib.licenses; [ mit ];
+    maintainers = [ lib.maintainers.pyrox0 ];
+    mainProgram = "doc2dash";
+  };
+})
