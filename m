From: "adjoly" <contact@adjoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langextract: init at 1.0.9
Date: Wed, 15 Oct 2025 06:50:03 +0000
Message-ID: <452175.patch.cf21722deb2d@nixpkgs.nixlore.dev>
In-Reply-To: <452175@nixpkgs.nixlore.dev>
References: <452175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452175/commits/cf21722deb2ddb47ac16f0e924f7d8dc66f24474
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langextract/default.nix    | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/langextract/default.nix

diff --git a/pkgs/development/python-modules/langextract/default.nix b/pkgs/development/python-modules/langextract/default.nix
new file mode 100644
index 000000000000..f2af3f4d4ff8
--- /dev/null
+++ b/pkgs/development/python-modules/langextract/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  absl-py,
+  aiohttp,
+  async-timeout,
+  exceptiongroup,
+  google-genai,
+  ml-collections,
+  more-itertools,
+  numpy,
+  pandas,
+  pydantic,
+  python-dotenv,
+  pyyaml,
+  requests,
+  tqdm,
+  typing-extensions,
+  setuptools-scm,
+}:
+buildPythonPackage rec {
+  pname = "langextract";
+  version = "1.0.9";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SUHxYZ8+PfgrOIWDguT3E7b5kvJ1bJIzu7XxsOhyN5c=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    absl-py
+    aiohttp
+    async-timeout
+    more-itertools
+    numpy
+    pandas
+    requests
+    tqdm
+    typing-extensions
+    pydantic
+    python-dotenv
+    pyyaml
+    exceptiongroup
+    google-genai
+    ml-collections
+  ];
+
+  meta = with lib; {
+    description = "A library for extracting structured data from language models";
+    homepage = "https://github.com/google/langextract";
+    license = licenses.asl20;
+    maintainers = [ maintainers.keyzox ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 620c8b990268..172c8b7e21d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8014,6 +8014,8 @@ self: super: with self; {
 
   langdetect = callPackage ../development/python-modules/langdetect { };
 
+  langextract = callPackage ../development/python-modules/langextract/default.nix { };
+
   langfuse = callPackage ../development/python-modules/langfuse { };
 
   langgraph = callPackage ../development/python-modules/langgraph { };
