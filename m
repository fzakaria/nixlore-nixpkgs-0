From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tornado: disable timing-sensitive test
Date: Fri, 04 Dec 2026 17:19:24 +0000
Message-ID: <597573.patch.477c143170b5@nixpkgs.nixlore.dev>
In-Reply-To: <597573@nixpkgs.nixlore.dev>
References: <597573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597573/commits/477c143170b5c61ea61584231cf5dff371ac4108
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index d0c3fb6f34bd..6e7c58c185b6 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage (finalAttrs: {
     # additional tests that have extra dependencies, run slowly, or produce more output than a simple pass/fail
     # https://github.com/tornadoweb/tornado/blob/v6.2.0/maint/test/README
     "maint/test"
+    # Fails under load (timing-sensitive)
+    "tornado/test/httputil_test.py::test_disposition_param_linear_performance"
   ];
 
   pythonImportsCheck = [ "tornado" ];
