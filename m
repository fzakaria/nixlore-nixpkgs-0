From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiohwenergy: patch async_timeout
Date: Sat, 15 Nov 2025 10:47:10 +0000
Message-ID: <461875.patch.f4cf313507c8@nixpkgs.nixlore.dev>
In-Reply-To: <461875@nixpkgs.nixlore.dev>
References: <461875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461875/commits/f4cf313507c86bdc00c730988c699c40ef98018f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohwenergy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aiohwenergy/default.nix b/pkgs/development/python-modules/aiohwenergy/default.nix
index 101900561c16..736d6805c7d3 100644
--- a/pkgs/development/python-modules/aiohwenergy/default.nix
+++ b/pkgs/development/python-modules/aiohwenergy/default.nix
@@ -18,6 +18,12 @@ buildPythonPackage rec {
     hash = "sha256-WfkwIxyDzLNzhWNWST/V3iN9Bhu2oXDwGiA5UXCq5ho=";
   };
 
+  postPatch = ''
+    # Replace async_timeout with asyncio.timeout
+    substituteInPlace aiohwenergy/hwenergy.py \
+      --replace-fail "async_timeout" "asyncio"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ aiohttp ];
