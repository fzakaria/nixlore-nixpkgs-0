From: "A Frederick Christensen" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kobodl: init at 0.14.1
Date: Wed, 25 Nov 2026 21:53:28 +0000
Message-ID: <593312.patch.9c2f1893a819@nixpkgs.nixlore.dev>
In-Reply-To: <593312@nixpkgs.nixlore.dev>
References: <593312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593312/commits/9c2f1893a81914f2ec844cd37b15b798105f139a
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kobodl/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ko/kobodl/package.nix

diff --git a/pkgs/by-name/ko/kobodl/package.nix b/pkgs/by-name/ko/kobodl/package.nix
new file mode 100644
index 000000000000..cf88bfcc49d1
--- /dev/null
+++ b/pkgs/by-name/ko/kobodl/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "kobodl";
+  version = "0.14.1";
+  src = fetchFromGitHub {
+    owner = "subdavis";
+    repo = "kobo-book-downloader";
+    rev = "0.14.1";
+    hash = "sha256-i8YHrflBqB2S3cDzSd02NWnLCIZ1ipwGY1XeOKKAL+k=";
+  };
+
+  pyproject = true;
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    dataclasses-json
+    flask
+    pycryptodome
+    requests
+    tabulate
+    setuptools
+  ];
+
+  # "dataclasses" is built into Nix's python
+  pythonRemoveDeps = [ "dataclasses" ];
+
+  # Allow the versions present in Nix (they work)
+  pythonRelaxDeps = [
+    "dataclasses-json"
+    "flask"
+    "setuptools"
+    "tabulate"
+  ];
+
+  meta = {
+    description = "Kobo Book Downloader";
+    homepage = "https://github.com/subdavis/kobo-book-downloader";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.fauxmight ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "kobodl";
+  };
+}
