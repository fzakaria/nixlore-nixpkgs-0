From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ritualsgenie: init at 0.1.0
Date: Mon, 23 Nov 2026 17:25:25 +0000
Message-ID: <592198.patch.d969fdf9bb6c@nixpkgs.nixlore.dev>
In-Reply-To: <592198@nixpkgs.nixlore.dev>
References: <592198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592198/commits/d969fdf9bb6c25e65a3c810ec5445433874986ce
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ritualsgenie/default.nix   | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/ritualsgenie/default.nix

diff --git a/pkgs/development/python-modules/ritualsgenie/default.nix b/pkgs/development/python-modules/ritualsgenie/default.nix
new file mode 100644
index 000000000000..476e8ef8e346
--- /dev/null
+++ b/pkgs/development/python-modules/ritualsgenie/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+  aioresponses,
+  awesomeversion,
+  mashumaro,
+  orjson,
+  poetry-core,
+  probatio,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  rich,
+  syrupy,
+  typer,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ritualsgenie";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frenck";
+    repo = "python-ritualsgenie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WnoEcwBnPj7ww0ddp93FMha94hlB1LqTq0WQwv+/pus=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    awesomeversion
+    mashumaro
+    orjson
+    probatio
+    yarl
+  ];
+
+  optional-dependencies.cli = [
+    rich
+    typer
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
+  pythonImportsCheck = [ "ritualsgenie" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Rituals Perfume Genie API";
+    homepage = "https://github.com/frenck/python-ritualsgenie";
+    changelog = "https://github.com/frenck/python-ritualsgenie/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..39f36ff2dbca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18598,6 +18598,8 @@ self: super: with self; {
 
   ritassist = callPackage ../development/python-modules/ritassist { };
 
+  ritualsgenie = callPackage ../development/python-modules/ritualsgenie { };
+
   rivet = toPythonModule (pkgs.rivet.override { python3 = python; });
 
   rjpl = callPackage ../development/python-modules/rjpl { };
