From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stargate-libcds: remove `optional cond [...]`
Date: Wed, 23 Sep 2026 22:07:08 +0000
Message-ID: <566334.patch.a805424cc00a@nixpkgs.nixlore.dev>
In-Reply-To: <566334@nixpkgs.nixlore.dev>
References: <566334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566334/commits/a805424cc00aa4f32fdb89070735b06b4126ff02
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Produced by:

```
git cherry-pick 87528a7aa68139810f409bab99cf8f918b928879
nix shell --impure \
    --expr '(import ./ci { }).pkgs.ast-grep' \
    --command ast-grep \
    --config ci/ast-grep/sgconfig.yml \
    scan --warning --update-all .
```
---
 pkgs/by-name/st/stargate-libcds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stargate-libcds/package.nix b/pkgs/by-name/st/stargate-libcds/package.nix
index a024dcea2c09..be3d879475f2 100644
--- a/pkgs/by-name/st/stargate-libcds/package.nix
+++ b/pkgs/by-name/st/stargate-libcds/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     PLAT_FLAGS = toString (
       [ ]
-      ++ lib.optional stdenv.hostPlatform.isx86_64 [
+      ++ lib.optionals stdenv.hostPlatform.isx86_64 [
         "-mfpmath=sse"
         "-mssse3"
       ]
