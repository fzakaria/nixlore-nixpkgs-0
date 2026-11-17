From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.lorawan-connection: init at 1.3.2
Date: Tue, 17 Nov 2026 03:29:17 +0000
Message-ID: <589296.patch.fd3cd0b3bfdb@nixpkgs.nixlore.dev>
In-Reply-To: <589296@nixpkgs.nixlore.dev>
References: <589296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589296/commits/fd3cd0b3bfdb06269bab3c505069ad880398c726
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lorawan-connection/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/lorawan-connection/default.nix

diff --git a/pkgs/development/python-modules/lorawan-connection/default.nix b/pkgs/development/python-modules/lorawan-connection/default.nix
new file mode 100644
index 000000000000..1bf0fa7ef1bf
--- /dev/null
+++ b/pkgs/development/python-modules/lorawan-connection/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  chirpstack-api,
+  fetchFromGitHub,
+  grpcio,
+  hatchling,
+  protobuf,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lorawan-connection";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "lorawan-connection";
+    tag = finalAttrs.version;
+    hash = "sha256-Q3E0YEAf5169+URxVpeicObuY6CNuWnDMrg8F8oYKCw=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  optional-dependencies = {
+    chirpstack = [ chirpstack-api ];
+    tts = [
+      grpcio
+      protobuf
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "lorawan_connection" ];
+
+  meta = {
+    description = "Backend-neutral LoRaWAN events and device collections for Python";
+    homepage = "https://github.com/home-assistant-libs/lorawan-connection";
+    changelog = "https://github.com/home-assistant-libs/lorawan-connection/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..d208cbe92922 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10472,6 +10472,8 @@ self: super: with self; {
 
   loqedapi = callPackage ../development/python-modules/loqedapi { };
 
+  lorawan-connection = callPackage ../development/python-modules/lorawan-connection { };
+
   loro = callPackage ../development/python-modules/loro { };
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
