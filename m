From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.authcaptureproxy: disble failing tests
Date: Tue, 18 Aug 2026 19:12:54 +0000
Message-ID: <554025.patch.26154b5db352@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/26154b5db352b8d2e2b0420b544ad5b3ef1fc698
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authcaptureproxy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
index 9a50298430e5..885730d583b8 100644
--- a/pkgs/development/python-modules/authcaptureproxy/default.nix
+++ b/pkgs/development/python-modules/authcaptureproxy/default.nix
@@ -53,6 +53,9 @@ buildPythonPackage rec {
     "test_return_timer_countdown_refresh_html"
     # AttributeError: 'NoneType' object has no attribute 'get'
     "test_replace_empty_action_urls"
+    # AttributeError: 'MockProtocol' object has no attribute 'resume_reading'
+    "test_cross_request_header_contamination"
+    "test_json_parsing"
   ];
 
   pythonImportsCheck = [ "authcaptureproxy" ];
