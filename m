From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nixos-vars: Make generation logic respec --dry-run
Date: Wed, 29 Jul 2026 18:51:25 +0000
Message-ID: <547171.patch.17d2198a5a47@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/17d2198a5a47e9d049cdbcbf91a639ddb4e41ec8
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/exec.py     | 2 +-
 pkgs/by-name/ni/nixos-vars/src/generate.py | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/exec.py b/pkgs/by-name/ni/nixos-vars/src/exec.py
index 07a44b492cd7..039a99f02f76 100644
--- a/pkgs/by-name/ni/nixos-vars/src/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/exec.py
@@ -85,7 +85,7 @@ def rebuild_order(config: VarsConfig) -> List[str]:
 
 		for dep in generator.dependencies:
 			if dep in order:
-				print(f"- '{item}' (dependency '{dep}' changed)")
+				print(f"- '{item}' (dependency '{dep}' has changed)")
 				order.append(item)
 				break
 		else:
diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
index 2c39f9015897..c7327ec1483e 100644
--- a/pkgs/by-name/ni/nixos-vars/src/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/src/generate.py
@@ -24,6 +24,10 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 			generator = config.generators[entry]
 			binary = build_binary(generator.script)
 
+			if args.dry_run:
+				print(f"Generating '{entry}'")
+				continue
+
 			for dep_name in generator.dependencies:
 				dep = config.generators[dep_name]
 				os.makedirs(in_dir / dep_name)
