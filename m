From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxStable: remove rtmp as default module
Date: Sun, 27 Sep 2026 13:06:25 +0000
Message-ID: <567484.patch.4575de1b7c03@nixpkgs.nixlore.dev>
In-Reply-To: <567484@nixpkgs.nixlore.dev>
References: <567484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567484/commits/4575de1b7c03ae901cab09cd0c22a65a9ba06308
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `rtmp` as default module only in `nginxStable` seems like an odd
choice. Users likely expect that nginxStable and nginxMainline behave
equal in this regard.

It's unclear, why rtmp is in our default nginx, it's there since at least
2015[^1] and I couldn't find any reason why. It's also unmaintained with
its last release being made in 2021[^2].

[^1]: see 9424238d143ce
[^2]: https://github.com/arut/nginx-rtmp-module/tags
---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/top-level/all-packages.nix      | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ea817d1b158f..5eb3446f043b 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -171,6 +171,8 @@
 - `replaceVarsWith` now enables `strictDeps` and `__structuredAttrs` and passing these attributes to the function is no longer allowed.
    By extension, `replaceVars` now also enables `strictDeps` and `__structuredAttrs`.
 
+- `nginx` / `nginxStable` is now built without the `rtmp` nginx module by default. You can enable it again using `nginx.override { modules = [ pkgs.nginxModules.rtmp ]; }`
+
 - `buildFHSEnvChroot` has been removed after deprecation in 23.05.
 
 - `leafnode` has been removed, as it was an unmaintained alpha-release of leafnode 2 and has a dependency on the EOL PRCE-library. Consider using `leafnode1` instead, which is still maintained.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..8f9ca0e8a2c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7291,7 +7291,6 @@ with pkgs;
     # We don't use `with` statement here on purpose!
     # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
     modules = [
-      nginxModules.rtmp
       nginxModules.moreheaders
     ];
   };
