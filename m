From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.django-user_agents: init at 0.4.0
Date: Tue, 17 Feb 2026 11:57:07 +0000
Message-ID: <491371.patch.9e1a20986570@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/9e1a2098657029b5f4644281c78dc1812f40c8dd
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-user-agents/default.nix            | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-user-agents/default.nix

diff --git a/pkgs/development/python-modules/django-user-agents/default.nix b/pkgs/development/python-modules/django-user-agents/default.nix
new file mode 100644
index 000000000000..b5c775a9a689
--- /dev/null
+++ b/pkgs/development/python-modules/django-user-agents/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  setuptools,
+  user-agents,
+}:
+
+buildPythonPackage rec {
+  pname = "django-user_agents";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "selwin";
+    repo = "django-user_agents";
+    tag = "v${version}";
+    hash = "sha256-xn0PaS/OTgQaj8fry/xnEMX151nJTs6StkeNc3Qfg0k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    user-agents
+  ];
+
+  prePatch = ''substituteInPlace django_user_agents/tests/urls.py --replace-fail "from django.conf.urls import url" "from django.urls import re_path as url"'';
+
+  checkPhase = ''
+    runHook preCheck
+
+    python -Wd manage.py test
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A django package that allows easy identification of visitor's browser";
+    homepage = "https://github.com/selwin/django-user_agents";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrtipson ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4e970471bb3..fe5d1898366c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4377,6 +4377,8 @@ self: super: with self; {
 
   django-types = callPackage ../development/python-modules/django-types { };
 
+  django-user-agents = callPackage ../development/python-modules/django-user-agents { };
+
   django-versatileimagefield =
     callPackage ../development/python-modules/django-versatileimagefield
       { };
