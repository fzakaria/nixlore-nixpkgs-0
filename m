From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] word-search-generator: init at 3.2.4
Date: Wed, 20 May 2026 21:06:41 +0000
Message-ID: <522381.patch.716a9bf57aac@nixpkgs.nixlore.dev>
In-Reply-To: <522381@nixpkgs.nixlore.dev>
References: <522381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522381/commits/716a9bf57aac8239bb7d1a4007ccbf5e6b701abb
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wo/word-search-generator/package.nix      | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/wo/word-search-generator/package.nix

diff --git a/pkgs/by-name/wo/word-search-generator/package.nix b/pkgs/by-name/wo/word-search-generator/package.nix
new file mode 100644
index 000000000000..bb84e1aeb534
--- /dev/null
+++ b/pkgs/by-name/wo/word-search-generator/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "word-search-generator";
+  version = "3.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thelabcat";
+    repo = "word-search-generator";
+    rev = "v${version}";
+    hash = "sha256-sImBEPJBXTA+l8+dRKOtPf8THm/sX7mp9J3fsIIYhYY=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    numpy
+    pyside6
+    tkinter
+  ];
+
+  meta = {
+    description = "Create your own word search puzzles automatically from a list of words";
+    homepage = "https://github.com/thelabcat/word-search-generator";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ chkno ];
+    mainProgram = "wordsearchgen";
+  };
+
+  __structuredAttrs = true;
+}
