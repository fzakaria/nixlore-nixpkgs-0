From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] checkov: fix build failure by relaxing the aiodns requirement
Date: Fri, 27 Feb 2026 16:13:09 +0000
Message-ID: <494858.patch.ea3496116dde@nixpkgs.nixlore.dev>
In-Reply-To: <494858@nixpkgs.nixlore.dev>
References: <494858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494858/commits/ea3496116dded96fc7780cf5d99468f3990cb5f0
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aiodns bumped its major version because it now requires pycares >=
5.0.0 (which nix has), not because of any other breaking changes.
---
 pkgs/by-name/ch/checkov/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 45ecb9a2fb3f..012c72121da4 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -48,6 +48,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "aiodns" # breaking change is that it requires pycares >= 5.0.0, which is fine.
     "asteval"
     "bc-detect-secrets"
     "bc-python-hcl2"
