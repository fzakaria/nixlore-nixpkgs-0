From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] lib.strings.versionAtLeast: avoid an extra function call
Date: Mon, 11 May 2026 17:27:42 +0000
Message-ID: <519085.patch.f908b7a78c07@nixpkgs.nixlore.dev>
In-Reply-To: <519085@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085/commits/f908b7a78c0751e56a88e0381caf4084c7537540
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 9268f6453820..f9b653ff1670 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1999,7 +1999,7 @@ rec {
 
     :::
   */
-  versionAtLeast = v1: v2: !versionOlder v1 v2;
+  versionAtLeast = v1: v2: compareVersions v2 v1 != 1;
 
   /**
     This function takes an argument `x` that's either a derivation or a
