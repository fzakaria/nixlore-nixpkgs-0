From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stack-pr: init at 0.1.7
Date: Sun, 23 Aug 2026 21:06:45 +0000
Message-ID: <555856.patch.c4aa07d044ff@nixpkgs.nixlore.dev>
In-Reply-To: <555856@nixpkgs.nixlore.dev>
References: <555856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555856/commits/c4aa07d044ffa927f7a06c2137b0c48ac678a407
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stack-pr/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/st/stack-pr/package.nix

diff --git a/pkgs/by-name/st/stack-pr/package.nix b/pkgs/by-name/st/stack-pr/package.nix
new file mode 100644
index 000000000000..92f9c1c3dbb5
--- /dev/null
+++ b/pkgs/by-name/st/stack-pr/package.nix
@@ -0,0 +1,31 @@
+{
+	python3Packages,
+	fetchFromGitHub,
+	lib,
+	git,
+	gh,
+	makeWrapper,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+		pname = "stack-pr";
+		version = "0.1.7";
+		pyproject = true;
+		build-system = [python3Packages.pdm-backend];
+
+		src =
+			fetchFromGitHub {
+				repo = "stack-pr";
+				owner = "modular";
+				rev = "${finalAttrs.version}";
+				hash = "sha256-bOzSUE0bRMV6mskFjEJ0hDOnS7YpCrEpREf8ASXJkdU=";
+			};
+
+		nativeBuildInputs = [
+			makeWrapper
+		];
+
+		postFixup = ''
+			wrapProgram $out/bin/stack-pr \
+			    --prefix PATH : ${lib.makeBinPath [git gh]}
+		'';
+	})
