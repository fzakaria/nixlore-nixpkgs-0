From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] smbcrawler: init at 1.2.0
Date: Sat, 04 Oct 2025 23:55:59 +0000
Message-ID: <448686.patch.d78f8a5999f0@nixpkgs.nixlore.dev>
In-Reply-To: <448686@nixpkgs.nixlore.dev>
References: <448686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448686/commits/d78f8a5999f0fed81012af9a994478a8df585464
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool that takes credentials and a list of hosts and crawls
through shares

https://github.com/SySS-Research/smbcrawler
---
 pkgs/by-name/sm/smbcrawler/package.nix | 60 ++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/sm/smbcrawler/package.nix

diff --git a/pkgs/by-name/sm/smbcrawler/package.nix b/pkgs/by-name/sm/smbcrawler/package.nix
new file mode 100644
index 000000000000..4938f1953c75
--- /dev/null
+++ b/pkgs/by-name/sm/smbcrawler/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "smbcrawler";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SySS-Research";
+    repo = "smbcrawler";
+    tag = version;
+    hash = "sha256-9hom/4wNCiBp70s0a3K4dq1BOcoVV+yAeiPQlvQ7yUw=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    click
+    impacket
+    lxml
+    peewee
+    python-libnmap
+    python-magic
+    pyyaml
+    xdg-base-dirs
+    zundler
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    binary-conversion = [
+      markitdown
+    ];
+  };
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "smbcrawler" ];
+
+  disabledTests = [
+    # Tests are container-based
+    "test_base_guest_access"
+    "test_full"
+  ];
+
+  meta = {
+    description = "Tool that takes credentials and a list of hosts and crawls through shares";
+    homepage = "https://github.com/SySS-Research/smbcrawler";
+    changelog = "https://github.com/SySS-Research/smbcrawler/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "smbcrawler";
+  };
+}
