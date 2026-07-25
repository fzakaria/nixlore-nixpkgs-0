From: "vksarchy" <vks@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] risp: init at 0.1.0
Date: Sat, 25 Jul 2026 11:12:58 +0000
Message-ID: <545571.patch.f8b3b7bcf915@nixpkgs.nixlore.dev>
In-Reply-To: <545571@nixpkgs.nixlore.dev>
References: <545571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545571/commits/f8b3b7bcf91523cb78fc5eb8f0c0cc9a117a2a1b
X-GitHub-Login: vksarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/risp/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ri/risp/package.nix

diff --git a/pkgs/by-name/ri/risp/package.nix b/pkgs/by-name/ri/risp/package.nix
new file mode 100644
index 000000000000..e5918147a0d8
--- /dev/null
+++ b/pkgs/by-name/ri/risp/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "risp";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vksarchy";
+    repo = "risp";
+    rev = "v${version}";
+    hash = "sha256-l7wGc6OKt0UvreH84+hRA6FLZguYjidV3hxpRWd1dvo=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    rich
+    ebooklib
+    pypdf
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "risp"
+    "risp.cli"
+  ];
+
+  meta = {
+    description = "Terminal RSVP speed reader for text, Markdown, Org, PDF, and EPUB";
+    longDescription = ''
+      risp (Rapid Interactive Serial Presentation) shows documents as a
+      per-word RSVP stream with an optical recognition point (ORP) focus
+      letter, adjustable WPM, ETA, and sentence context on pause.
+    '';
+    homepage = "https://github.com/vksarchy/risp";
+    license = lib.licenses.mit;
+    mainProgram = "risp";
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+}
\ No newline at end of file
