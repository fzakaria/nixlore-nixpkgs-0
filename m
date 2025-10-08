From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-gradient: init at 0.1.22
Date: Wed, 08 Oct 2025 20:29:52 +0000
Message-ID: <450062.patch.4e6ee38270b4@nixpkgs.nixlore.dev>
In-Reply-To: <450062@nixpkgs.nixlore.dev>
References: <450062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450062/commits/4e6ee38270b47cefc98aa931f21d7820d33b0fe6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/digitalocean/langchain-gradient

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../langchain-gradient/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-gradient/default.nix

diff --git a/pkgs/development/python-modules/langchain-gradient/default.nix b/pkgs/development/python-modules/langchain-gradient/default.nix
new file mode 100644
index 000000000000..6eadf992a21f
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-gradient/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  langchain-core,
+  python-digitalocean,
+  langchain-tests,
+  gradient,
+  python-dotenv,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-gradient";
+  version = "0.1.22";
+  pyproject = true;
+
+  # GH doesn't have any tags unfortunately
+  src = fetchPypi {
+    inherit version;
+    pname = "langchain_gradient";
+    hash = "sha256-JnKqGmvJ0dPttjS0Kgn/lPc8al4cwK3pOerx/ELfgCo=";
+  };
+
+  pythonRemoveDeps = [ "c63a5cfe-b235-4fbe-8bbb-82a9e02a482a-python" ];
+
+  pythonRelaxDeps = [ "gradient" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    langchain-core
+    python-digitalocean
+    langchain-tests
+    python-dotenv
+    gradient
+  ];
+
+  # marshmallow.exceptions.StringNotCollectionError: "only" should be a collection of strings.
+  # Support for marshmallow > 3
+  # pythonImportsCheck = [ "langchain_gradient" ];
+
+  # all tests require networking + a valid API key
+  doCheck = false;
+
+  meta = {
+    description = "Langchain Gradient Integration";
+    homepage = "https://github.com/digitalocean/langchain-gradient";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69b61f580320..b04534fed2ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7974,6 +7974,8 @@ self: super: with self; {
 
   langchain-google-genai = callPackage ../development/python-modules/langchain-google-genai { };
 
+  langchain-gradient = callPackage ../development/python-modules/langchain-gradient { };
+
   langchain-groq = callPackage ../development/python-modules/langchain-groq { };
 
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
