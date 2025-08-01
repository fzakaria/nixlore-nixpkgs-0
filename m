From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashback: init at 2.30.0
Date: Fri, 01 Aug 2025 12:22:06 +0000
Message-ID: <430102.patch.a1513633100f@nixpkgs.nixlore.dev>
In-Reply-To: <430102@nixpkgs.nixlore.dev>
References: <430102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430102/commits/a1513633100f8613c8110abf5f17bab301bb1168
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashback/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/fl/flashback/package.nix

diff --git a/pkgs/by-name/fl/flashback/package.nix b/pkgs/by-name/fl/flashback/package.nix
new file mode 100644
index 000000000000..ef9ac2a586f0
--- /dev/null
+++ b/pkgs/by-name/fl/flashback/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "flashback";
+  version = "2.30.0";
+  __structuredAttrs = true;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cachebag";
+    repo = "flashback";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hZpsLI/diCnw/ORjDLt3VzyTJcl519TH2bOoHL8bODY=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    click
+    colorama
+    google-api-python-client
+    platformdirs
+    python-dotenv
+    tabulate
+    textual
+  ];
+
+  pythonImportsCheck = [ "flashback" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Find old YouTube gems that the algorithm hides";
+    longDescription = ''
+      A YouTube search tool that helps you find older content by
+      searching videos from specific years.  Available as both a
+      Terminal User Interface (TUI - Thanks to Textual) and Command
+      Line Interface (CLI).
+    '';
+    homepage = "https://github.com/cachebag/flashback";
+    changelog = "https://github.com/cachebag/flashback/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ytflashback";
+  };
+})
