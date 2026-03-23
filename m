From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.cwl-upgrader: fix build
Date: Mon, 23 Mar 2026 04:22:32 +0000
Message-ID: <502396.patch.3ae030d97288@nixpkgs.nixlore.dev>
In-Reply-To: <502396@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396/commits/3ae030d97288544a75b97d03190eae9cd00610f7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cwl-upgrader/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cwl-upgrader/default.nix b/pkgs/development/python-modules/cwl-upgrader/default.nix
index 6dccb78314b6..18d4fcf96218 100644
--- a/pkgs/development/python-modules/cwl-upgrader/default.nix
+++ b/pkgs/development/python-modules/cwl-upgrader/default.nix
@@ -23,9 +23,8 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    # Version detection doesn't work for schema_salad
     substituteInPlace pyproject.toml \
-      --replace '"schema_salad",' ""
+      --replace-fail "ruamel.yaml >= 0.16.0, < 0.19" "ruamel.yaml"
   '';
 
   nativeBuildInputs = [ setuptools ];
