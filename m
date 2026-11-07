From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.pybars3: add `meta.knownVulnerabilities`
Date: Sat, 07 Nov 2026 17:47:10 +0000
Message-ID: <584605.patch.df9cd344cbeb@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/df9cd344cbeb2eb5831ca5f2da4730303cb6bc65
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there's no patch, and it turns out that [pybars3 is now
unsupported](https://github.com/wbond/pybars3/issues/88#issuecomment-5178690581).

nixpkgs only needs pybars3 for kikit. I've reached out to kikit about
dropping it: <https://github.com/yaqwsx/KiKit/issues/948>.

refs: https://github.com/NixOS/nixpkgs/issues/581340
(cherry picked from commit 5863113af4c15a7e440e33310fe7bbf1469feadb)
---
 pkgs/development/python-modules/pybars3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pybars3/default.nix b/pkgs/development/python-modules/pybars3/default.nix
index 7ebeeaee2fb3..b7e26a34227d 100644
--- a/pkgs/development/python-modules/pybars3/default.nix
+++ b/pkgs/development/python-modules/pybars3/default.nix
@@ -34,5 +34,8 @@ buildPythonPackage rec {
       jfly
       matusf
     ];
+    knownVulnerabilities = [
+      "CVE-2026-119716: Code Injection via Bracketed Path Segments"
+    ];
   };
 }
