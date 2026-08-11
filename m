From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scat: init at 2.0.0
Date: Tue, 11 Aug 2026 15:34:19 +0000
Message-ID: <551533.patch.2f7442b21e9d@nixpkgs.nixlore.dev>
In-Reply-To: <551533@nixpkgs.nixlore.dev>
References: <551533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551533/commits/2f7442b21e9d762494bbc0c6094e4c5f663961d7
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scat/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/scat/default.nix

diff --git a/pkgs/development/python-modules/scat/default.nix b/pkgs/development/python-modules/scat/default.nix
new file mode 100644
index 000000000000..cfd3d46107d5
--- /dev/null
+++ b/pkgs/development/python-modules/scat/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  unittestCheckHook,
+  python,
+  pyusb,
+  pyserial,
+  bitstring,
+  packaging,
+  libscrc,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scat";
+  version = "2.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fgsect";
+    repo = "scat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/O168L44AHGMOPbTFCTjFrgpcdTvabdXFnIMXK+2gyI=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pyusb
+    pyserial
+    bitstring
+    packaging
+    libscrc
+  ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "Signaling Collection and Analysis Tool";
+    homepage = "https://github.com/fgsect/scat";
+    changelog = "https://github.com/fgsect/scat/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b276f224ff94..647b008ef1e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18271,6 +18271,8 @@ self: super: with self; {
     inherit (pkgs) libpcap; # Avoid confusion with python package of the same name
   };
 
+  scat = callPackage ../development/python-modules/scat { };
+
   scenedetect = callPackage ../development/python-modules/scenedetect { };
 
   schedula = callPackage ../development/python-modules/schedula { };
