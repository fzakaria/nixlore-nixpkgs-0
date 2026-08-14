From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgx: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:28:48 +0000
Message-ID: <552762.patch.fae971027c91@nixpkgs.nixlore.dev>
In-Reply-To: <552762@nixpkgs.nixlore.dev>
References: <552762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552762/commits/fae971027c91f1d730f66b23f827aaf8ebc6ddc5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchgx/default.nix b/pkgs/build-support/fetchgx/default.nix
index 49211c44949c..6bf6059904a8 100644
--- a/pkgs/build-support/fetchgx/default.nix
+++ b/pkgs/build-support/fetchgx/default.nix
@@ -26,6 +26,9 @@ lib.fetchers.withNormalizedHash { } (
       gx-go
     ];
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
