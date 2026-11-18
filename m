From: "Ivy Xu" <fakeshadow1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gh-profiler: init at 0.10.0, add IvyXu420 as a maintianer
Date: Wed, 18 Nov 2026 09:01:38 +0000
Message-ID: <589825.patch.202a837f3658@nixpkgs.nixlore.dev>
In-Reply-To: <589825@nixpkgs.nixlore.dev>
References: <589825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589825/commits/202a837f365829ba068d4b19bb9efdadd8c2b2ee
X-GitHub-Login: IvyXu420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-profiler/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-profiler/package.nix

diff --git a/pkgs/by-name/gh/gh-profiler/package.nix b/pkgs/by-name/gh/gh-profiler/package.nix
new file mode 100644
index 000000000000..2d47855638f2
--- /dev/null
+++ b/pkgs/by-name/gh/gh-profiler/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gh-profiler";
+  version = "0.10.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ehmatthes";
+    repo = "gh-profiler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OoeU1UXKuYEKreskEldll9O8SrEpjPpZxu51ABXBPJs=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    httpx2
+    humanize
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "gh_profiler"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Examine a GH user's profile, to help quickly decide how much to invest in their contributions";
+    homepage = "https://github.com/ehmatthes/gh-profiler";
+    changelog = "https://github.com/ehmatthes/gh-profiler/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ivyxu ];
+    mainProgram = "gh-profiler";
+  };
+})
