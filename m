From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webanalyzer: init at 3.6.2
Date: Thu, 25 Jun 2026 11:52:13 +0000
Message-ID: <535259.patch.b49a2f8343c7@nixpkgs.nixlore.dev>
In-Reply-To: <535259@nixpkgs.nixlore.dev>
References: <535259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535259/commits/b49a2f8343c779e2bab0c543333452ea70627cb4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for comprehensive domain analysis

https://github.com/frkndncr/WebAnalyzer
---
 pkgs/by-name/we/webanalyzer/package.nix | 75 +++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/we/webanalyzer/package.nix

diff --git a/pkgs/by-name/we/webanalyzer/package.nix b/pkgs/by-name/we/webanalyzer/package.nix
new file mode 100644
index 000000000000..320fec32c1af
--- /dev/null
+++ b/pkgs/by-name/we/webanalyzer/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3,
+  nmap,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "webanalyzer";
+  version = "3.6.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "frkndncr";
+    repo = "WebAnalyzer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yMIL/rhED9Jbz7iQCMJx3VGlFW+rHiqRZgTeWLspa3s=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    aiohttp
+    beautifulsoup4
+    curl-cffi
+    dnspython
+    fake-useragent
+    fastapi
+    httpx
+    iso3166
+    langdetect
+    mysql-connector
+    nest-asyncio
+    phonenumbers
+    psutil
+    pycountry
+    pyjwt
+    pyopenssl
+    pydantic
+    python-multipart
+    python-nmap
+    python-whois
+    requests
+    rich
+    tabulate
+    timezonefinder
+    tldextract
+    tqdm
+    urllib3
+    uvicorn
+    validators
+  ];
+
+  # python-nmap shells out to the nmap binary at runtime
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ nmap ]}"
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for comprehensive domain analysis";
+    homepage = "https://github.com/frkndncr/WebAnalyzer";
+    changelog = "https://github.com/frkndncr/WebAnalyzer/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "webanalyzer";
+  };
+})
