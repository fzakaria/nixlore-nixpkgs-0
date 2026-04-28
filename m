From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.strings.versionAtLeast: only use builtins
Date: Tue, 28 Apr 2026 18:16:26 +0000
Message-ID: <514494.patch.5fb6b6909386@nixpkgs.nixlore.dev>
In-Reply-To: <514494@nixpkgs.nixlore.dev>
References: <514494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514494/commits/5fb6b690938680e7b0a90e34e8eeda8f969d96e5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used a lot in stdenv, so saving the single beta reduction is
worth it.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index d6170fdf39e3..dc76e2da0dfc 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1986,7 +1986,7 @@ rec {
 
     :::
   */
-  versionAtLeast = v1: v2: !versionOlder v1 v2;
+  versionAtLeast = v1: v2: compareVersions v2 v1 != 1;
 
   /**
     This function takes an argument `x` that's either a derivation or a
