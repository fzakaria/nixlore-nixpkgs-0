From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.obsidian-media: init at 2.0.0
Date: Thu, 05 Mar 2026 15:32:46 +0000
Message-ID: <496915.patch.ad7bfa2a2c44@nixpkgs.nixlore.dev>
In-Reply-To: <496915@nixpkgs.nixlore.dev>
References: <496915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496915/commits/ad7bfa2a2c44166193a03f9248e59629b77b7739
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/obsidian-media/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/obsidian-media/default.nix

diff --git a/pkgs/development/python-modules/obsidian-media/default.nix b/pkgs/development/python-modules/obsidian-media/default.nix
new file mode 100644
index 000000000000..1168aee8b5fa
--- /dev/null
+++ b/pkgs/development/python-modules/obsidian-media/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  markdown,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "obsidian-media";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GooRoo";
+    repo = "obsidian-media";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+JerHkpQExP2ytYFFxNbsvAJInUqVg/483KtywP38/g=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    markdown
+  ];
+
+  pythonImportsCheck = [
+    "obsidian_media"
+  ];
+
+  # No tests are available
+  doCheck = false;
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/GooRoo/obsidian-media";
+    license = with lib.licenses; [
+      bsd3
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "obsidian-media";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d3e36ee7137..3f49ba555514 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11267,6 +11267,8 @@ self: super: with self; {
 
   obsidian-callouts = callPackage ../development/python-modules/obsidian-callouts { };
 
+  obsidian-media = callPackage ../development/python-modules/obsidian-media { };
+
   obspy = callPackage ../development/python-modules/obspy { };
 
   oca-port = callPackage ../development/python-modules/oca-port { };
