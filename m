From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.django-vcache: init at 1.0.0
Date: Fri, 06 Mar 2026 16:41:26 +0000
Message-ID: <497264.patch.2e1ee510ad0d@nixpkgs.nixlore.dev>
In-Reply-To: <497264@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264/commits/2e1ee510ad0d50452055909880263f279567c83d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-vcache/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-vcache/default.nix

diff --git a/pkgs/development/python-modules/django-vcache/default.nix b/pkgs/development/python-modules/django-vcache/default.nix
new file mode 100644
index 000000000000..a2cad50a356f
--- /dev/null
+++ b/pkgs/development/python-modules/django-vcache/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  croniter,
+  django,
+  fetchFromGitLab,
+  hatchling,
+  ormsgpack,
+  prometheus-client,
+  pythonOlder,
+  valkey,
+  zstd,
+}:
+
+buildPythonPackage rec {
+  pname = "django-vcache";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "django-vcache";
+    tag = "v${version}";
+    hash = "sha256-bOHEw4nl82tFjHiJdmyW0LleKMpjUh8uu4crGp6IsWY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    ormsgpack
+    croniter
+    valkey
+  ]
+  ++ valkey.optional-dependencies.libvalkey
+  ++ lib.optional (pythonOlder "3.14") zstd;
+
+  optional-dependencies = {
+    metrics = [ prometheus-client ];
+    valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
+  };
+
+  pythonImportsCheck = [ "django_vcache" ];
+
+  # requires valkey sentinel cluster
+  doCheck = false;
+
+  meta = {
+    description = "Specialized, lightweight Django cache backend for Valkey";
+    homepage = "https://gitlab.com/glitchtip/django-vcache/";
+    changelog = "https://gitlab.com/glitchtip/django-vcache/-/blob/main/CHANGELOG.md#${
+      lib.replaceString "." "" version
+    }";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      defelo
+      felbinger
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a21ae262dab..3ce449e87b64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4426,6 +4426,8 @@ self: super: with self; {
 
   django-valkey = callPackage ../development/python-modules/django-valkey { };
 
+  django-vcache = callPackage ../development/python-modules/django-vcache { };
+
   django-versatileimagefield =
     callPackage ../development/python-modules/django-versatileimagefield
       { };
