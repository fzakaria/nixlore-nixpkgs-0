From: "Joao Palharini" <joao@palharini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimme-aws-creds: use okta_2 instead of okta
Date: Fri, 10 Jul 2026 19:37:24 +0000
Message-ID: <540482.patch.83fea24d5be6@nixpkgs.nixlore.dev>
In-Reply-To: <540482@nixpkgs.nixlore.dev>
References: <540482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540482/commits/83fea24d5be624c3641a9e25e5e6568a667afda8
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gimme-aws-creds 2.8.2 requires okta < 3. Fixes the build broken by the okta 3.1.0 update.
---
 pkgs/by-name/gi/gimme-aws-creds/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gimme-aws-creds/package.nix b/pkgs/by-name/gi/gimme-aws-creds/package.nix
index 1975f835df96..54db8fc50716 100644
--- a/pkgs/by-name/gi/gimme-aws-creds/package.nix
+++ b/pkgs/by-name/gi/gimme-aws-creds/package.nix
@@ -33,7 +33,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     beautifulsoup4
     ctap-keyring-device
     requests
-    okta
+    # gimme-aws-creds 2.8.2 requires okta < 3; drop this once a release lands
+    # with support for okta 3 (upstream master has already migrated to it)
+    okta_2
     pyjwt
     html5lib
     furl
