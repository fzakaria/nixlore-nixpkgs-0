From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.wapiti-arsenic: relax packaging
Date: Wed, 27 May 2026 10:16:53 +0000
Message-ID: <524794.patch.4e48a3f04956@nixpkgs.nixlore.dev>
In-Reply-To: <524794@nixpkgs.nixlore.dev>
References: <524794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524794/commits/4e48a3f0495671a86fa5ea45cb20aa609f3b736e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wapiti-arsenic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/wapiti-arsenic/default.nix b/pkgs/development/python-modules/wapiti-arsenic/default.nix
index bf4f4f92bcc8..000ee16faa1d 100644
--- a/pkgs/development/python-modules/wapiti-arsenic/default.nix
+++ b/pkgs/development/python-modules/wapiti-arsenic/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-snIKEdrBOIfPeHkVLv0X5lsBzDbOtDrbOj4m8UNCj60=";
   };
 
+  pythonRelaxDeps = [ "packaging" ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "poetry>=2.1.3" "poetry-core" \
