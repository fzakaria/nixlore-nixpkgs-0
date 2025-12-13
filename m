From: "Luna Borowska" <luna@borowska.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iocaine_3: init at 3.0.1
Date: Sat, 13 Dec 2025 12:00:06 +0000
Message-ID: <470420.patch.f88637afcdbf@nixpkgs.nixlore.dev>
In-Reply-To: <470420@nixpkgs.nixlore.dev>
References: <470420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470420/commits/f88637afcdbff1312e9498cbabc6d0e485cb9b70
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iocaine_3/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/io/iocaine_3/package.nix

diff --git a/pkgs/by-name/io/iocaine_3/package.nix b/pkgs/by-name/io/iocaine_3/package.nix
new file mode 100644
index 000000000000..6d7adab50c8a
--- /dev/null
+++ b/pkgs/by-name/io/iocaine_3/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "iocaine";
+  version = "3.0.1";
+
+  src = fetchFromGitea {
+    domain = "git.madhouse-project.org";
+    owner = "iocaine";
+    repo = "iocaine";
+    tag = "iocaine-${version}";
+    hash = "sha256-FLjoOAiKwxQ6fs/p943lb4+vM8cXHlThBCeyBdo1GRo=";
+  };
+
+  cargoHash = "sha256-UDsF8OeylCz0YfmhZ+phfQfC9HpweI51G4OHnK1dDfk=";
+
+  meta = {
+    description = "Deadliest poison known to AI";
+    homepage = "https://iocaine.madhouse-project.org/";
+    changelog = "https://git.madhouse-project.org/iocaine/iocaine/src/tag/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sugar700 ];
+    mainProgram = "iocaine";
+  };
+}
