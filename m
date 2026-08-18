From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncstorage-rs: set updatescript if dbBackend == mysql
Date: Tue, 18 Aug 2026 12:09:50 +0000
Message-ID: <553897.patch.b569781cd818@nixpkgs.nixlore.dev>
In-Reply-To: <553897@nixpkgs.nixlore.dev>
References: <553897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553897/commits/b569781cd818fac8cead2473d34f5373412d2670
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there are two toplevel invocations of this package, two PRs will be
created for a package bump. See the one for
[mysql](https://github.com/NixOS/nixpkgs/pull/552988/changes) and
[pgsql](https://github.com/NixOS/nixpkgs/pull/552989).
---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index 0d0616ad6948..57dfd3217d5d 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # almost all tests need a DB to test against
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = lib.mkIf (dbBackend == "mysql") nix-update-script { };
 
   passthru.tests = {
     firefox-syncserver =
