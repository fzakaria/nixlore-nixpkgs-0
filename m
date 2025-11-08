From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-bin: fix julia-bin.withPackages (followup)
Date: Sat, 08 Nov 2025 07:43:30 +0000
Message-ID: <459691.patch.6e3daa1de811@nixpkgs.nixlore.dev>
In-Reply-To: <459691@nixpkgs.nixlore.dev>
References: <459691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459691/commits/6e3daa1de8117060f44a1b05fbd88635b66f4365
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix #458171 on nixos-unstable #458218 was sufficient. However for
nixos-25.05, its backport #458268 is NOT sufficient because
`update_package_add()` is called at two places.

This commit updates the second invocation of `update_package_add()`.

Not-cherry-picked-because: The code patched here is not present in master.
---
 pkgs/development/julia-modules/resolve_packages.jl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/resolve_packages.jl b/pkgs/development/julia-modules/resolve_packages.jl
index a1ce9a517896..2e679648c905 100644
--- a/pkgs/development/julia-modules/resolve_packages.jl
+++ b/pkgs/development/julia-modules/resolve_packages.jl
@@ -87,7 +87,7 @@ if VERSION >= VersionNumber("1.9")
             push!(orig_pkgs, pkg)
             ctx.env.project.deps[name] = uuid
             entry = Pkg.Types.manifest_info(ctx.env.manifest, uuid)
-            if VERSION >= VersionNumber("1.11")
+            if VERSION >= VersionNumber("1.11") && VERSION < VersionNumber("1.12")
                 orig_pkgs[length(orig_pkgs)] = update_package_add(ctx, pkg, entry, nothing, nothing, false)
             else
                 orig_pkgs[length(orig_pkgs)] = update_package_add(ctx, pkg, entry, false)
