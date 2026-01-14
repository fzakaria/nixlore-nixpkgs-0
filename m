From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scrapy-splash: mark as broken as of scrapy 2.14
Date: Wed, 14 Jan 2026 21:56:28 +0000
Message-ID: <480177.patch.502a6f059680@nixpkgs.nixlore.dev>
In-Reply-To: <480177@nixpkgs.nixlore.dev>
References: <480177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480177/commits/502a6f059680190ced10d31d986080bec7ab4562
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also: https://github.com/scrapy-plugins/scrapy-splash/issues/327
---
 pkgs/development/python-modules/scrapy-splash/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/scrapy-splash/default.nix b/pkgs/development/python-modules/scrapy-splash/default.nix
index a6491a8d3d17..2d060b70fc12 100644
--- a/pkgs/development/python-modules/scrapy-splash/default.nix
+++ b/pkgs/development/python-modules/scrapy-splash/default.nix
@@ -43,5 +43,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/scrapy-plugins/scrapy-splash";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ evanjs ];
+    # incompatible with scrapy >= 2.14
+    # also deprecated by scrapy committers, see https://github.com/scrapy-plugins/scrapy-splash/issues/327
+    broken = true;
   };
 }
