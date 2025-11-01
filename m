From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: 7.0.25 -> 7.0.26
Date: Sat, 01 Nov 2025 12:41:26 +0000
Message-ID: <457535.patch.9b0969c52853@nixpkgs.nixlore.dev>
In-Reply-To: <457535@nixpkgs.nixlore.dev>
References: <457535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457535/commits/9b0969c52853ba063e4fcfa1f387529b40e9b2c2
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/7.0.nix            |  4 +--
 .../nosql/mongodb/mongodb7-SConstruct.patch   | 29 ++-----------------
 2 files changed, 4 insertions(+), 29 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index 17f3be0cd410..e1185c9165c1 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.25";
-  sha256 = "sha256-RAJg1uXGZKi9qOPvW9UK/j0JFTftL8YwGcE7YnZ4Tks=";
+  version = "7.0.26";
+  sha256 = "sha256-731rmMz5C2cmOVKRWmT439uiRUW3kWQCz2/l/Ffk9zI=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
diff --git a/pkgs/servers/nosql/mongodb/mongodb7-SConstruct.patch b/pkgs/servers/nosql/mongodb/mongodb7-SConstruct.patch
index e5489ea38dfd..1bdc133b3eba 100644
--- a/pkgs/servers/nosql/mongodb/mongodb7-SConstruct.patch
+++ b/pkgs/servers/nosql/mongodb/mongodb7-SConstruct.patch
@@ -1,33 +1,8 @@
 diff --git a/SConstruct b/SConstruct
-index 07579349b83..68a26f26a49 100644
+index 4ec07a36a51..0010dcb6d27 100644
 --- a/SConstruct
 +++ b/SConstruct
-@@ -23,7 +23,6 @@ from pkg_resources import parse_version
- 
- import SCons
- import SCons.Script
--from mongo_tooling_metrics.lib.top_level_metrics import SConsToolingMetrics
- from site_scons.mongo import build_profiles
- 
- # This must be first, even before EnsureSConsVersion, if
-@@ -1653,16 +1652,6 @@ env = Environment(variables=env_vars, **envDict)
- del envDict
- env.AddMethod(lambda env, name, **kwargs: add_option(name, **kwargs), 'AddOption')
- 
--# The placement of this is intentional. Here we setup an atexit method to store tooling metrics.
--# We should only register this function after env, env_vars and the parser have been properly initialized.
--SConsToolingMetrics.register_metrics(
--    utc_starttime=datetime.utcnow(),
--    artifact_dir=env.Dir('$BUILD_DIR').get_abspath(),
--    env_vars=env_vars,
--    env=env,
--    parser=_parser,
--)
--
- if get_option('build-metrics'):
-     env['BUILD_METRICS_ARTIFACTS_DIR'] = '$BUILD_ROOT/$VARIANT_DIR'
-     env.Tool('build_metrics')
-@@ -3549,33 +3538,6 @@ def doConfigure(myenv):
+@@ -3535,33 +3535,6 @@ def doConfigure(myenv):
          myenv.AddMethod(
              functools.partial(var_func, var=var, func=CheckFlag), f"Check{var}Supported")
  
