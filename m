From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {python3Packages.,}oidc-provider-mock: init at 0.4.8
Date: Sun, 23 Aug 2026 06:20:47 +0000
Message-ID: <555638.patch.df4c0db1ef47@nixpkgs.nixlore.dev>
In-Reply-To: <555638@nixpkgs.nixlore.dev>
References: <555638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555638/commits/df4c0db1ef47cb586120c9a917239fb6bc20e46b
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/oi/oidc-provider-mock/package.nix |  2 +
 .../oidc-provider-mock/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/oi/oidc-provider-mock/package.nix
 create mode 100644 pkgs/development/python-modules/oidc-provider-mock/default.nix

diff --git a/pkgs/by-name/oi/oidc-provider-mock/package.nix b/pkgs/by-name/oi/oidc-provider-mock/package.nix
new file mode 100644
index 000000000000..b5589991efc7
--- /dev/null
+++ b/pkgs/by-name/oi/oidc-provider-mock/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.oidc-provider-mock
diff --git a/pkgs/development/python-modules/oidc-provider-mock/default.nix b/pkgs/development/python-modules/oidc-provider-mock/default.nix
new file mode 100644
index 000000000000..a1a5713e75b7
--- /dev/null
+++ b/pkgs/development/python-modules/oidc-provider-mock/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+
+  # build-system
+  hatchling,
+  # dependencies
+  authlib,
+  flask,
+  htpy,
+  httpx2,
+  joserfc,
+  pydantic,
+  pyyaml,
+  typing-extensions,
+  uvicorn,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "oidc-provider-mock";
+  version = "0.4.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "oidc_provider_mock";
+    inherit (finalAttrs) version;
+    hash = "sha256-6uNUIk59cp+sSuG/8W3k/Hrl91+cNnAgXnTPY2AuBN4=";
+  };
+
+  build-system = [ hatchling ];
+  dependencies = [
+    authlib
+    flask
+    htpy
+    httpx2
+    joserfc
+    pydantic
+    pyyaml
+    typing-extensions
+    uvicorn
+  ];
+
+  pythonImportsCheck = [ "oidc_provider_mock" ];
+
+  meta = {
+    description = "A mock OpenID Provider server to test and develop OpenID Connect authentication";
+    homepage = "https://github.com/geigerzaehler/oidc-provider-mock";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stefanboca ];
+    mainProgram = "oidc-provider-mock";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5a2efc0883b..d49aedba990d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12659,6 +12659,8 @@ self: super: with self; {
 
   oic = callPackage ../development/python-modules/oic { };
 
+  oidc-provider-mock = callPackage ../development/python-modules/oidc-provider-mock { };
+
   oinker = callPackage ../development/python-modules/oinker { };
 
   okonomiyaki = callPackage ../development/python-modules/okonomiyaki { };
