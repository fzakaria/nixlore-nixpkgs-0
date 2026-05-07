From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.oinker: init at 0.1.2
Date: Thu, 07 May 2026 02:35:48 +0000
Message-ID: <517510.patch.03ade12f968c@nixpkgs.nixlore.dev>
In-Reply-To: <517510@nixpkgs.nixlore.dev>
References: <517510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517510/commits/03ade12f968c9eb9a5d044cef20c27c79d0fa6c2
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oinker/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/oinker/default.nix

diff --git a/pkgs/development/python-modules/oinker/default.nix b/pkgs/development/python-modules/oinker/default.nix
new file mode 100644
index 000000000000..5647a0ccc059
--- /dev/null
+++ b/pkgs/development/python-modules/oinker/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  uv-build,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "oinker";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "major";
+    repo = "oinker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jDQKTllteOL30mY089URl/36hY3f5KzSFPNubqnd0d8=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ httpx ];
+
+  pythonImportsCheck = [ "oinker" ];
+
+  meta = {
+    description = "Pythonic client library for Porkbun DNS";
+    mainProgram = "oinker";
+    homepage = "https://major.github.io/oinker";
+    changelog = "https://github.com/major/oinker/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 770ef1bcca24..94118c83168f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11427,6 +11427,8 @@ self: super: with self; {
 
   oic = callPackage ../development/python-modules/oic { };
 
+  oinker = callPackage ../development/python-modules/oinker { };
+
   okonomiyaki = callPackage ../development/python-modules/okonomiyaki { };
 
   okta = callPackage ../development/python-modules/okta { };
