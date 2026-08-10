From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pybraendstofpriser: init at 2.2.0
Date: Mon, 10 Aug 2026 21:06:52 +0000
Message-ID: <551272.patch.6093017bf351@nixpkgs.nixlore.dev>
In-Reply-To: <551272@nixpkgs.nixlore.dev>
References: <551272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551272/commits/6093017bf351f0f649024eb2af5686e4c5772761
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pybraendstofpriser/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybraendstofpriser/default.nix

diff --git a/pkgs/development/python-modules/pybraendstofpriser/default.nix b/pkgs/development/python-modules/pybraendstofpriser/default.nix
new file mode 100644
index 000000000000..654462339877
--- /dev/null
+++ b/pkgs/development/python-modules/pybraendstofpriser/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pyprojectVersionPatchHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pybraendstofpriser";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MTrab";
+    repo = "pybraendstofpriser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U3apX4t4c4Gb14b9KznVJdYmlGyuzjG6fzpseT1v2+U=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ aiohttp ];
+
+  # The test script requires an API key and network access.
+  doCheck = false;
+
+  pythonImportsCheck = [ "pybraendstofpriser" ];
+
+  meta = {
+    description = "Library for fetching fuel prices from Fuelprices.dk API";
+    homepage = "https://github.com/MTrab/pybraendstofpriser";
+    changelog = "https://github.com/MTrab/pybraendstofpriser/releases/tag/${finalAttrs.src.tag}";
+    # Awaiting license clarification from upstream.
+    # https://github.com/MTrab/pybraendstofpriser/issues/44
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..b2ce51aa9702 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14245,6 +14245,8 @@ self: super: with self; {
 
   pybox2d = callPackage ../development/python-modules/pybox2d { };
 
+  pybraendstofpriser = callPackage ../development/python-modules/pybraendstofpriser { };
+
   pybravia = callPackage ../development/python-modules/pybravia { };
 
   pybreaker = callPackage ../development/python-modules/pybreaker { };
