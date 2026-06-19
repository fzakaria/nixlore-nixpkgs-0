From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] wip: fiduswriter: init at 4.1.10
Date: Fri, 19 Jun 2026 10:45:14 +0000
Message-ID: <533259.patch.55700c1e198a@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/55700c1e198a7f5a04b00dafe7f88ff47d0e55a6
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 86 +++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/fi/fiduswriter/package.nix

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
new file mode 100644
index 000000000000..f746d3ced3bb
--- /dev/null
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "fiduswriter";
+  version = "4.1.10";
+  format = "setuptools"; # TODO: switch to pyproject when setuptools>=82.0.1
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fiduswriter";
+    repo = "fiduswriter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NkFJehSgwYwYUZaznZW63KEXR1wTf+Hpa+8ZM71aZ84=";
+  };
+
+  build-system = with python3Packages; [
+    babel
+    setuptools
+  ];
+
+  optional-dependencies = with python3Packages; {
+    books = [
+      fiduswriter-books
+    ];
+    citation-api-import = [
+      fiduswriter-citation-api-import
+    ];
+    gitrepo-export = [
+      fiduswriter-gitrepo-export
+    ];
+    languagetool = [
+      fiduswriter-languagetool
+    ];
+    mysql = [
+      mysqlclient
+    ];
+    ojs = [
+      fiduswriter-ojs
+    ];
+    orjson = [
+      orjson
+    ];
+    pandoc = [
+      fiduswriter-pandoc
+    ];
+    payment-paddle = [
+      fiduswriter-payment-paddle
+    ];
+    phplist = [
+      fiduswriter-phplist
+    ];
+    postgresql = [
+      psycopg2
+    ];
+    prosemirror-python = [
+      prosemirror
+    ];
+    prosemirror-rust = [
+      prosemirror-rs
+    ];
+    website = [
+      fiduswriter-website
+    ];
+  };
+
+  pythonImportsCheck = [
+    "fiduswriter"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fidus Writer is an online collaborative editor for academics";
+    homepage = "https://github.com/fiduswriter/fiduswriter";
+    changelog = "https://github.com/fiduswriter/fiduswriter/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "fiduswriter";
+    license = with lib.licenses; [ agpl3Only ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
