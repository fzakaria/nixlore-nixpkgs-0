From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.obsws-python: init at 5.5
Date: Tue, 20 Jan 2026 01:07:56 +0000
Message-ID: <481819.patch.813d15c9a586@nixpkgs.nixlore.dev>
In-Reply-To: <481819@nixpkgs.nixlore.dev>
References: <481819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481819/commits/813d15c9a5869273aaaeb62690fcebde26a9188b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/obsws-python/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/obsws-python/default.nix

diff --git a/pkgs/development/python-modules/obsws-python/default.nix b/pkgs/development/python-modules/obsws-python/default.nix
new file mode 100644
index 000000000000..f5beeab35a55
--- /dev/null
+++ b/pkgs/development/python-modules/obsws-python/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  tomli,
+  websocket-client,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "obsws-python";
+  version = "5.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aatikturk";
+    repo = "obsws-python";
+    rev = "f70583d7ca250c1f3a0df768d3cfd41663a6023b"; # no tags
+    hash = "sha256-krIiSmn/56Ao4fH6Y7JSQ11Euqt0tIq4JJjxqrt8MZc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    tomli
+    websocket-client
+  ];
+
+  doCheck = false; # attempts to connect to OBS
+
+  meta = {
+    description = "Python SDK for OBS Studio WebSocket v5.0";
+    homepage = "https://github.com/aatikturk/obsws-python";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f35eef96a8ce..d1d597dc0282 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11332,6 +11332,8 @@ self: super: with self; {
 
   obstore = callPackage ../development/python-modules/obstore { };
 
+  obsws-python = callPackage ../development/python-modules/obsws-python { };
+
   oca-port = callPackage ../development/python-modules/oca-port { };
 
   ochre = callPackage ../development/python-modules/ochre { };
