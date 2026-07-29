From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] nixos-vars: Add rudimentary error handling to generation logic
Date: Wed, 29 Jul 2026 18:51:24 +0000
Message-ID: <547171.patch.f40e08b23e60@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/f40e08b23e60e6391bc91b22918fbe0bb4461641
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/generate.py | 57 ++++++++++++----------
 1 file changed, 32 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
index 87d0f8225796..2c39f9015897 100644
--- a/pkgs/by-name/ni/nixos-vars/src/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/src/generate.py
@@ -11,40 +11,47 @@ from .error import VarsError
 def generate_vars(args: VarsArgs, config: VarsConfig):
 	order = rebuild_order(config)
 
-	try:
-		# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
-		# single temporary directory is not a concern.
-		with tempfile.TemporaryDirectory() as temp:
-			temp = Path(temp)
-			for entry in order:
-				in_dir = temp / entry / "in"
-				out_dir = temp / entry / "out"
-				os.makedirs(in_dir)
-				os.makedirs(out_dir)
-
-				generator = config.generators[entry]
-				binary = build_binary(generator.script)
-
-				for dep_name in generator.dependencies:
-					dep = config.generators[dep_name]
-					os.makedirs(in_dir / dep_name)
-					for file in dep.files:
+	# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
+	# single temporary directory is not a concern.
+	with tempfile.TemporaryDirectory() as temp:
+		temp = Path(temp)
+		for entry in order:
+			in_dir = temp / entry / "in"
+			out_dir = temp / entry / "out"
+			os.makedirs(in_dir)
+			os.makedirs(out_dir)
+
+			generator = config.generators[entry]
+			binary = build_binary(generator.script)
+
+			for dep_name in generator.dependencies:
+				dep = config.generators[dep_name]
+				os.makedirs(in_dir / dep_name)
+				for file in dep.files:
+					try:
 						get_secret(
 							config, dep, file, in_dir / dep_name / file.name
 						)
+					except subprocess.CalledProcessError as e:
+						raise VarsError(
+							f"Error getting '{entry}/{file.name}': {e.stderr}"
+						)
 
-				print(binary, in_dir, out_dir)
-				result = subprocess.run(
+			try:
+				subprocess.run(
 					[binary],
 					env={"in": in_dir, "out": out_dir},
 					capture_output=True,
 					check=True,
 					text=True,
 				)
+			except subprocess.CalledProcessError as e:
+				raise VarsError(f"Error generating '{entry}': {e.stderr}")
 
-				for file in generator.files:
+			for file in generator.files:
+				try:
 					set_secret(config, generator, file, out_dir / file.name)
-
-				print(result)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(f"Error building:\n{e.stderr}")
+				except subprocess.CalledProcessError as e:
+					raise VarsError(
+						f"Error setting '{entry}/{file.name}': {e.stderr}"
+					)
