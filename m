From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: fix FOD hash
Date: Fri, 12 Dec 2025 14:36:35 +0000
Message-ID: <470161.patch.e9444254dc07@nixpkgs.nixlore.dev>
In-Reply-To: <470161@nixpkgs.nixlore.dev>
References: <470161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470161/commits/e9444254dc071712cc58609b891cc16019427adb
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix FOD hash for `src` with tag `v1.19.1`

Upstream seems to have moved `v1.19.1` tag:
https://github.com/openucx/ucx/commits/v1.19.1/
and "rereleased"
https://github.com/openucx/ucx/releases/tag/v1.19.1
because of:
https://www.github.com/openucx/ucx/pull/11039
after update PR was merged in nixpkgs.

Now `v1.19.1` tag points to commit:
https://github.com/openucx/ucx/commit/7009d7a19b1c2464224a3fe117a4155fb29298f5
instead of commit it pointed to before:
https://github.com/openucx/ucx/commit/a702467fd479dde8699f1f3d329733f51d0a9ab9
(confirmed by changing `rev`, it produces previous hash)

Fixes build failure:
```
error: hash mismatch in fixed-output derivation '/nix/store/wyy75b1nangzbxsfv80rflv34dvr4irv-source.drv':
         specified: sha256-goANgYuMO1yColKOrqoBOj+yh68OSW7O8Ppng/pd4b0=
            got:    sha256-54yLejOFdCa2KYstZuo+hZ5lSQR8WTZMa7lS0prc5NY=
```
---
 pkgs/by-name/uc/ucx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index 6d99bdd2c949..9c984b3913ac 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "openucx";
     repo = "ucx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-goANgYuMO1yColKOrqoBOj+yh68OSW7O8Ppng/pd4b0=";
+    hash = "sha256-54yLejOFdCa2KYstZuo+hZ5lSQR8WTZMa7lS0prc5NY=";
   };
 
   outputs = [
