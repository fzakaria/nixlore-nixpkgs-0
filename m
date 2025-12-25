From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] search-vulns: init at 0.8.4
Date: Thu, 25 Dec 2025 16:55:20 +0000
Message-ID: <474150.patch.32769b43e30e@nixpkgs.nixlore.dev>
In-Reply-To: <474150@nixpkgs.nixlore.dev>
References: <474150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474150/commits/32769b43e30e94832fe34a0f91f233c3ba00d433
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search for known vulnerabilities in software using software titles
or a CPE 2.3 string

https://github.com/ra1nb0rn/search_vulns
---
 pkgs/by-name/se/search-vulns/package.nix | 71 ++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/se/search-vulns/package.nix

diff --git a/pkgs/by-name/se/search-vulns/package.nix b/pkgs/by-name/se/search-vulns/package.nix
new file mode 100644
index 000000000000..ec0f84ff5f8f
--- /dev/null
+++ b/pkgs/by-name/se/search-vulns/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "search-vulns";
+  version = "0.8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ra1nb0rn";
+    repo = "search_vulns";
+    tag = "v${version}";
+    hash = "sha256-lvFx+ozbw7cYAJvaEFkeFxG+CfvbvDO0VRuNJ/Ub+bA=";
+    fetchSubmodules = true;
+  };
+
+  pythonRelaxDeps = [ "cpe-search" ];
+
+  build-system = with python3.pkgs; [ hatchling ];
+
+  dependencies = with python3.pkgs; [
+    aiohttp
+    aiolimiter
+    cpe-search
+    cvss
+    requests
+    tqdm
+    ujson
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    all = [
+      aiohttp
+      aiolimiter
+      cpe-search
+      cvss
+      flask
+      gevent
+      gunicorn
+      mariadb
+      markdown
+      requests
+      tqdm
+      ujson
+    ];
+    mariadb = [ mariadb ];
+    web = [
+      flask
+      gevent
+      gunicorn
+      markdown
+    ];
+  };
+
+  pythonImportsCheck = [ "search_vulns" ];
+
+  # Re-evaluate with the next release
+  doCheck = false;
+
+  meta = {
+    description = "Search for known vulnerabilities in software using software titles or a CPE 2.3 string";
+    homepage = "https://github.com/ra1nb0rn/search_vulns";
+    changelog = "https://github.com/ra1nb0rn/search_vulns/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "search_vulns";
+  };
+}
