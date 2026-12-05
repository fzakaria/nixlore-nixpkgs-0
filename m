From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaio: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:31:59 +0000
Message-ID: <598004.patch.50db85378daa@nixpkgs.nixlore.dev>
In-Reply-To: <598004@nixpkgs.nixlore.dev>
References: <598004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598004/commits/50db85378daa18ab2eb1a47060f6ac371fac4de4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libaio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libaio/package.nix b/pkgs/by-name/li/libaio/package.nix
index d803c65219e9..c69f0cc00c75 100644
--- a/pkgs/by-name/li/libaio/package.nix
+++ b/pkgs/by-name/li/libaio/package.nix
@@ -15,12 +15,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8TofYbwsnenv5GuC6FjkUt9rBTULEb5nhknuxr2ckQg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postPatch = ''
     patchShebangs harness
 
     # Makefile is too optimistic, gcc is too smart
     substituteInPlace harness/Makefile \
-      --replace "-Werror" ""
+      --replace-fail "-Werror" ""
   '';
 
   makeFlags = [
