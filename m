From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] import-cargo-lock: shallow clone if allowBuiltinFetchGit is set
Date: Wed, 22 Oct 2025 04:43:54 +0000
Message-ID: <454440.patch.457d9e4c6603@nixpkgs.nixlore.dev>
In-Reply-To: <454440@nixpkgs.nixlore.dev>
References: <454440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454440/commits/457d9e4c660386994f178c619bd3d435f91915c2
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This significantly improves performance when fetching rust dependencies via import-cargo-lock.nix when builtin git fetching is enabled.

This should not affect any package within nixpkgs, as allowBuiltinFetchGit is only an option for downstream packages.
---
 pkgs/build-support/rust/import-cargo-lock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index a3cd9b825ffc..eb0fe6e36355 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -191,7 +191,7 @@ let
             fetchGit {
               inherit (gitParts) url;
               rev = gitParts.sha;
-              allRefs = true;
+              shallow = true;
               submodules = true;
             }
           else
