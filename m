From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.aistudio-sdk: init at 0.3.8
Date: Tue, 28 Oct 2025 00:05:48 +0000
Message-ID: <456329.patch.fa6a2b673c5a@nixpkgs.nixlore.dev>
In-Reply-To: <456329@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329/commits/fa6a2b673c5a94392e5a4dad0f12782822849836
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aistudio-sdk/default.nix   | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/aistudio-sdk/default.nix

diff --git a/pkgs/development/python-modules/aistudio-sdk/default.nix b/pkgs/development/python-modules/aistudio-sdk/default.nix
new file mode 100644
index 000000000000..5d55607efa26
--- /dev/null
+++ b/pkgs/development/python-modules/aistudio-sdk/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  bce-python-sdk,
+  click,
+  prettytable,
+  psutil,
+  requests,
+  tqdm,
+}:
+
+let
+  version = "0.3.8";
+
+  format = "wheel";
+in
+buildPythonPackage {
+  pname = "aistudio-sdk";
+  inherit version format;
+
+  # No source code dist available
+  src = fetchPypi {
+    pname = "aistudio_sdk";
+    inherit version format;
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-v8lq9yQ6wu4zAwFISapAKHF8zlr6Yir4z+Oh1E0ZQdY=";
+  };
+
+  dependencies = [
+    bce-python-sdk
+    click
+    prettytable
+    psutil
+    requests
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "aistudio_sdk" ];
+
+  meta = {
+    description = "Python client library for the AIStudio API";
+    homepage = "https://pypi.org/project/aistudio-sdk";
+    license = lib.licenses.unfree;
+    mainProgram = "aistudio";
+    maintainers = with lib.maintainers; [ kyehn ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
