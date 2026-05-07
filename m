From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.plover-modal-dictionary: init at 0.0.3
Date: Thu, 07 May 2026 08:29:44 +0000
Message-ID: <517588.patch.e0a26f0ad6f2@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588/commits/e0a26f0ad6f2646070f464974b327562769e0929
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-modal-dictionary/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-modal-dictionary/default.nix

diff --git a/pkgs/development/python-modules/plover-modal-dictionary/default.nix b/pkgs/development/python-modules/plover-modal-dictionary/default.nix
new file mode 100644
index 000000000000..78aa6ba8f4b2
--- /dev/null
+++ b/pkgs/development/python-modules/plover-modal-dictionary/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  plover,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "plover-modal-dictionary";
+  # See https://pypi.org/project/plover-modal-dictionary/#history
+  # and https://github.com/Kaoffie/plover_modal_dictionary/issues/3
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kaoffie";
+    repo = "plover_modal_dictionary";
+    rev = "086f9784377454ace45c333d21ea8ca2666b0a06";
+    hash = "sha256-d5BYkjeGXfoYQibjr5wQFUmXU69dNrewkJ/Gi4c9eEI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    plover
+  ];
+
+  pythonImportsCheck = [
+    "plover_modal_dictionary"
+  ];
+
+  meta = {
+    description = "Modal Dictionaries for Plover";
+    homepage = "https://github.com/Kaoffie/plover_modal_dictionary";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      ShamrockLee
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 880f045b9101..b6a4203f611b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12672,6 +12672,8 @@ self: super: with self; {
 
   plover-last-translation = callPackage ../development/python-modules/plover-last-translation { };
 
+  plover-modal-dictionary = callPackage ../development/python-modules/plover-modal-dictionary { };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   plover_4 = callPackage ../development/python-modules/plover/4.nix {
