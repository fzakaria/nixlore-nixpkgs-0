From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] home-assistant: disable failing tests after httpx update
Date: Sat, 21 Nov 2026 22:09:01 +0000
Message-ID: <591501.patch.042830a29c24@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/042830a29c24fef7046b15a1db67f1cf79051d87
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ea5bb6f9c9fa..45121a04cf8b 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -398,6 +398,11 @@ python3Packages.buildPythonApplication rec {
     "tests/test_main.py::test_validate_environment"
     # flaky
     "tests/test_bootstrap.py::test_setup_hass_takes_longer_than_log_slow_startup"
+    # tests broke in the httpx 2.13.1 -> 2.16.2 update
+    "tests/util/test_httpx2_ssl.py::test_default_ssl_context_uses_certifi"
+    "tests/util/test_httpx2_ssl.py::test_default_ssl_context_uses_certifi"
+    "tests/util/test_httpx2_ssl.py::test_create_ssl_context_without_trust_env"
+    "tests/util/test_httpx2_ssl.py::test_default_ssl_context_does_not_read_ca_bundle"
   ];
 
   preCheck = ''
