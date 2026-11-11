From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.django-honeypot: init at 1.3.0
Date: Wed, 11 Nov 2026 18:15:37 +0000
Message-ID: <586836.patch.89c1793e6cc8@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/89c1793e6cc890fc4afda03e60a8255de5a9e9ec
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-honeypot/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-honeypot/default.nix

diff --git a/pkgs/development/python-modules/django-honeypot/default.nix b/pkgs/development/python-modules/django-honeypot/default.nix
new file mode 100644
index 000000000000..1a550d54d889
--- /dev/null
+++ b/pkgs/development/python-modules/django-honeypot/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  django,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-honeypot";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jpt";
+    repo = "django-honeypot";
+    tag = finalAttrs.version;
+    hash = "sha256-8j1/p+GD8ac+y/TT2K6SvJAYogAX3QC12LExt/nJeYk=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    python -m django test --settings test_settings --pythonpath=.
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "honeypot"
+  ];
+
+  meta = {
+    description = "Django honeypot field utilities";
+    homepage = "https://codeberg.org/jpt/django-honeypot";
+    license = lib.licenses.bsd2;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e1fd57777a0..25632a9527e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4779,6 +4779,8 @@ self: super: with self; {
 
   django-hijack = callPackage ../development/python-modules/django-hijack { };
 
+  django-honeypot = callPackage ../development/python-modules/django-honeypot { };
+
   django-htmx = callPackage ../development/python-modules/django-htmx { };
 
   django-i18nfield = callPackage ../development/python-modules/django-i18nfield { };
