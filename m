From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] weblate: Disable a failing test (#565921)
Date: Tue, 22 Sep 2026 17:35:22 +0000
Message-ID: <565943.patch.898595d709a7@nixpkgs.nixlore.dev>
In-Reply-To: <565943@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943/commits/898595d709a7109de20d38fcd85c0b0bfeaf5cdf
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 34f8533f3128..ba399005d446 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -343,6 +343,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # djangosaml2idp2 is not packaged yet
     "weblate/utils/tests/test_djangosaml2idp.py"
 
+    # Some issue related to presumably misconfigured data directory. See #565921 for details.
+    "weblate/fonts/tests/test_models.py::FontModelTest::test_cleanup"
+
     # Don't understand why
     "weblate/trans/tests/test_alert.py::WebsiteAlertSettingTest::test_website_alerts_enabled"
   ];
