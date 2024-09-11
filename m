From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] python3Packages.qubes-desktop-linux-common: init at 4.2.12
Date: Wed, 11 Sep 2024 15:55:38 +0000
Message-ID: <341215.patch.8f0cf2205e70@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/8f0cf2205e70d37c0f9b740ce113e62eb78551e3
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qubes-desktop-linux-commons/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/qubes-desktop-linux-commons/default.nix

diff --git a/pkgs/development/python-modules/qubes-desktop-linux-commons/default.nix b/pkgs/development/python-modules/qubes-desktop-linux-commons/default.nix
new file mode 100644
index 000000000000..b8f9395bfa66
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-desktop-linux-commons/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  distutils,
+  pyxdg,
+  qubes-core-admin-client,
+  qubes-imgconverter,
+  graphicsmagick,
+}:
+let
+  version = "4.2.12";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-desktop-linux-common";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-I/Kxn6nR+eqUU4bsyVPDeVHUQBS4kEsknllb3pdpdMc=";
+  };
+in
+buildPythonPackage {
+  inherit version src;
+  pname = "qubes-desktop-linux-common";
+  format = "setuptools";
+
+  nativeBuildInputs = [
+    graphicsmagick
+    distutils
+  ];
+
+  propagatedBuildInputs = [
+    pyxdg
+    qubes-core-admin-client
+    qubes-imgconverter
+    # Wanted at runtime
+    setuptools
+  ];
+
+  postInstall = ''
+    make install $makeFlags
+  '';
+
+  makeFlags = ["DESTDIR=$(out)"];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49a5a2df31b4..a7053f34925b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13289,6 +13289,8 @@ self: super: with self; {
     withPython = true;
   }).pythonModule;
 
+  qubes-desktop-linux-common = callPackage ../development/python-modules/qubes-desktop-linux-commons { };
+
   qubes-imgconverter = (pkgs.qubes-linux-utils.override {
     inherit python;
     withPython = true;
