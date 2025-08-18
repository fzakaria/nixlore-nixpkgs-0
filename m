From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: take custom priority for non-derivation paths
Date: Mon, 18 Aug 2025 19:59:34 +0000
Message-ID: <434810.patch.c3f6561535cc@nixpkgs.nixlore.dev>
In-Reply-To: <434810@nixpkgs.nixlore.dev>
References: <434810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434810/commits/c3f6561535cc2d3f86dbd372a807ba55757ea838
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take optional custom priority non-derivation paths
via the `priority` attribute of the path-like object.
E.g.
```nix
{
  paths = [
    {
      outPath = "<store-path>";
      priority = 2000;
    }
  ];
}
```
---
 pkgs/build-support/buildenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 6aaa59df0642..ef1177bab536 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -80,7 +80,7 @@ lib.makeOverridable (
         )
         # Add any extra outputs specified by the caller of `buildEnv`.
         ++ lib.filter (p: p != null) (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
-      priority = drv.meta.priority or lib.meta.defaultPriority;
+      priority = drv.meta.priority or drv.priority or lib.meta.defaultPriority;
     }) paths;
 
     pathsForClosure = lib.pipe chosenOutputs [
