From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdfium2: fix jq in update script
Date: Wed, 04 Nov 2026 05:20:49 +0000
Message-ID: <582996.patch.a8d63c95ef13@nixpkgs.nixlore.dev>
In-Reply-To: <582996@nixpkgs.nixlore.dev>
References: <582996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582996/commits/a8d63c95ef13f01995cc684fd17f54e976b42e63
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jq` argument was receiving a **python module** called `jq`, which broke
the update script when executed from an environment without an ambient
`jq` in PATH.
---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ec42e7b262a..c8a61f7c5223 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15982,7 +15982,9 @@ self: super: with self; {
 
   pypdf3 = callPackage ../development/python-modules/pypdf3 { };
 
-  pypdfium2 = callPackage ../development/python-modules/pypdfium2 { };
+  pypdfium2 = callPackage ../development/python-modules/pypdfium2 {
+    inherit (pkgs) jq;
+  };
 
   pypeg2 = callPackage ../development/python-modules/pypeg2 { };
 
