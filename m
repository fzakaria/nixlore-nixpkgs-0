From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.requests-http-message-signatures: init at 0.3.0
Date: Mon, 20 Oct 2025 19:56:11 +0000
Message-ID: <453976.patch.e8d174411fa8@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976/commits/e8d174411fa8a21aa371b99641a92b0b34dabdf5
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-http-message-signatures/default.nix

diff --git a/pkgs/development/python-modules/requests-http-message-signatures/default.nix b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
new file mode 100644
index 000000000000..94662782c827
--- /dev/null
+++ b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  poetry-core,
+  cryptography,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "requests-http-message-signatures";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "dev.funkwhale.audio";
+    owner = "funkwhale";
+    repo = "requests-http-message-signatures";
+    tag = version;
+    hash = "sha256-1GObY+bF5wwgjDORUlO61bmIadK+EpZtyYGMgS9Bqzg=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    cryptography
+    requests
+  ];
+
+  # Tests require network access.
+  doCheck = false;
+
+  pythonImportsCheck = [ "requests_http_message_signatures" ];
+
+  meta = {
+    description = "Request authentication plugin implementing IETF HTTP Message Signatures";
+    homepage = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures";
+    changelog = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures/-/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.ngi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6365e5d1ab6a..783ab5563ac1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16128,6 +16128,10 @@ self: super: with self; {
 
   requests-hawk = callPackage ../development/python-modules/requests-hawk { };
 
+  requests-http-message-signatures =
+    callPackage ../development/python-modules/requests-http-message-signatures
+      { };
+
   requests-http-signature = callPackage ../development/python-modules/requests-http-signature { };
 
   requests-kerberos = callPackage ../development/python-modules/requests-kerberos { };
