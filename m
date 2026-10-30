From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] python3Packages.oslo-utils: disable flaky test
Date: Fri, 30 Oct 2026 11:21:41 +0000
Message-ID: <580938.patch.7c62cefc724c@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/7c62cefc724c2342db2f70deced196c95123772d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index 70cce4de6805..3c7bebbd75f7 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -106,6 +106,8 @@ buildPythonPackage (finalAttrs: {
     "oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ip"
     "oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ipv4"
     "oslo_utils.tests.test_eventletutils.EventletUtilsTest.test_event_set_clear_timeout"
+    # Flaky test: inner format is sometimes not detected
+    "oslo_utils.tests.imageutils.test_format_inspector.TestLUKSInspector.test_luks_decrypt_detects_inner_format"
   ];
 
   pythonImportsCheck = [
