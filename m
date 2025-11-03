From: "Ivan Tarasov" <Ivan.Tarasov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-bin: fix julia-bin.withPackages
Date: Mon, 03 Nov 2025 19:46:13 +0000
Message-ID: <458218.patch.4562cd72bf7e@nixpkgs.nixlore.dev>
In-Reply-To: <458218@nixpkgs.nixlore.dev>
References: <458218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458218/commits/4562cd72bf7e59f543b1271fa97e67565ed2f456
X-GitHub-Login: ivant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/resolve_packages.jl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/resolve_packages.jl b/pkgs/development/julia-modules/resolve_packages.jl
index c53763827aab..845bfe7b7b3b 100644
--- a/pkgs/development/julia-modules/resolve_packages.jl
+++ b/pkgs/development/julia-modules/resolve_packages.jl
@@ -36,7 +36,7 @@ assert_can_add(ctx, pkgs)
 for (i, pkg) in pairs(pkgs)
     entry = Pkg.Types.manifest_info(ctx.env.manifest, pkg.uuid)
     is_dep = any(uuid -> uuid == pkg.uuid, [uuid for (name, uuid) in ctx.env.project.deps])
-    if VERSION >= VersionNumber("1.11")
+    if VERSION >= VersionNumber("1.11") && VERSION < VersionNumber("1.12")
         pkgs[i] = update_package_add(ctx, pkg, entry, nothing, nothing, is_dep)
     else
         pkgs[i] = update_package_add(ctx, pkg, entry, is_dep)
