From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pg-schema-diff: init at 1.0.2
Date: Mon, 13 Oct 2025 17:27:42 +0000
Message-ID: <451729.patch.ac1eea505601@nixpkgs.nixlore.dev>
In-Reply-To: <451729@nixpkgs.nixlore.dev>
References: <451729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451729/commits/ac1eea505601d51beadf9ac27203c5154836f865
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg-schema-diff/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pg/pg-schema-diff/package.nix

diff --git a/pkgs/by-name/pg/pg-schema-diff/package.nix b/pkgs/by-name/pg/pg-schema-diff/package.nix
new file mode 100644
index 000000000000..f4848d0857ff
--- /dev/null
+++ b/pkgs/by-name/pg/pg-schema-diff/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  postgresql,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pg-schema-diff";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "stripe";
+    repo = "pg-schema-diff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u0niTTqrzsI4u0OGY5qkgbitadcbEK/ElFGnPJsEMwo=";
+  };
+
+  nativeCheckInputs = [
+    postgresql
+  ];
+
+  vendorHash = "sha256-Hs3xrGP8eJwW3rQ9nViB9sqC8spjHV6rCoy1u/SYHak=";
+
+  meta = {
+    description = "Go library for diffing Postgres schemas and generating SQL migrations";
+    homepage = "https://github.com/stripe/pg-schema-diff";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.bitbloxhub ];
+    mainProgram = "pg-schema-diff";
+  };
+})
