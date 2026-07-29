From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] nixos-vars: Proper error messages for script failure + pick a unique error code for the exists script
Date: Wed, 29 Jul 2026 18:51:27 +0000
Message-ID: <547171.patch.5192f1e75cdf@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5192f1e75cdf485de634347221c6a8f5b03888d5
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix |  2 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/config.py |  6 ++-
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 50 +++++++++++++------
 .../ni/nixos-vars/nix_vars/nix/module.nix     |  2 +-
 4 files changed, 41 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index 8a9ead94db7d..3421d8e0ec67 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -21,7 +21,7 @@ in
         pkgs:
         pkgs.writeShellScript "exists" ''
           if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
-            exit 1
+            exit 42
           fi
         '';
       deploy = noop;
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
index 9c5cd6b22e2e..ebd5efe1ff47 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
@@ -27,6 +27,7 @@ class VarsPrompt:
 
 @dataclass
 class VarsGeneratorBackend:
+	name: str
 	get: str
 	set: str
 	exists: str
@@ -35,8 +36,9 @@ class VarsGeneratorBackend:
 	deploy: str
 	deployLocal: str
 
-	def from_jsom(json: Any) -> Self:
+	def from_jsom(name: str, json: Any) -> Self:
 		return VarsGeneratorBackend(
+			name=name,
 			get=json["get"],
 			set=json["set"],
 			exists=json["exists"],
@@ -105,7 +107,7 @@ class VarsConfig:
 			result.generators[k] = VarsGenerator.from_jsom(k, v)
 
 		for k, v in json["generatorBackends"].items():
-			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(v)
+			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(k, v)
 
 		referencedPrompts: Set[str] = set()
 		referencedGenerators: Set[str] = set()
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 039a99f02f76..df50917b35df 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -31,7 +31,17 @@ def file_exists(
 		capture_output=True,
 		text=True,
 	)
-	return result.returncode == 0
+
+	if result.returncode == 42:
+		return False
+
+	try:
+		result.check_returncode()
+		return True
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error running the {backend.name}/exists script for {generator.name}/{file.name} [Exit code: {e.returncode}]:\n{e.stderr}"
+		)
 
 
 def get_secret(
@@ -39,13 +49,18 @@ def get_secret(
 ):
 	backend = config.generatorBackends[generator.backend]
 	binary = build_binary(backend.get)
-	subprocess.run(
-		[binary, generator.name, file.name],
-		capture_output=True,
-		text=True,
-		check=True,
-		env={"out": out},
-	)
+	try:
+		subprocess.run(
+			[binary, generator.name, file.name],
+			capture_output=True,
+			text=True,
+			check=True,
+			env={"out": out},
+		)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error getting secret {generator.name}/{file.name} via the {backend.name} backend:\n{e.stderr}"
+		)
 
 
 def set_secret(
@@ -53,13 +68,18 @@ def set_secret(
 ):
 	backend = config.generatorBackends[generator.backend]
 	binary = build_binary(backend.set)
-	subprocess.run(
-		[binary, generator.name, file.name],
-		capture_output=True,
-		text=True,
-		check=True,
-		env={"in": at},
-	)
+	try:
+		subprocess.run(
+			[binary, generator.name, file.name],
+			capture_output=True,
+			text=True,
+			check=True,
+			env={"in": at},
+		)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error setting secret {generator.name}/{file.name} via the {backend.name} backend:\n{e.stderr}"
+		)
 
 
 def execution_order(config: VarsConfig) -> List[str]:
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index 44174d274bbe..e843cbb78914 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -43,7 +43,7 @@ let
 
         exists = delayedPackage ''
           Given $1=gen_name and $2=file_name, the script exists with status
-          code 0 if the secret exists, and with status code 1 otherwise.
+          code 0 if the secret exists, and with status code 42 otherwise.
         '';
 
         delete = nullableDelayedPackage ''
