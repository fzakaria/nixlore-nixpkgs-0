From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backblaze-b2: Add missing checkInput tenacity
Date: Fri, 01 Aug 2025 11:43:31 +0000
Message-ID: <430095.patch.ed82d6799144@nixpkgs.nixlore.dev>
In-Reply-To: <430095@nixpkgs.nixlore.dev>
References: <430095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430095/commits/ed82d6799144b0ed6a5bf09aab07527bb64609ca
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests failed for me on x86_64-linux before this change since #429515.
Adding the missing module lets them pass again.
---
 pkgs/by-name/ba/backblaze-b2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index c4ee5eb0aff2..4fc25ff8421c 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -52,6 +52,7 @@ python3Packages.buildPythonApplication rec {
     pexpect
     pytestCheckHook
     pytest-xdist
+    tenacity
   ];
 
   preCheck = ''
