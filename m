From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdschema: init at 0.15.2
Date: Wed, 02 Sep 2026 12:40:48 +0000
Message-ID: <559124.patch.05ab987c3d78@nixpkgs.nixlore.dev>
In-Reply-To: <559124@nixpkgs.nixlore.dev>
References: <559124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559124/commits/05ab987c3d780edccfc0f315e07616e85c24133c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdschema/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/md/mdschema/package.nix

diff --git a/pkgs/by-name/md/mdschema/package.nix b/pkgs/by-name/md/mdschema/package.nix
new file mode 100644
index 000000000000..1770a9502030
--- /dev/null
+++ b/pkgs/by-name/md/mdschema/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mdschema";
+  version = "0.15.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jackchuka";
+    repo = "mdschema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T7sBYkdxqp8VDRyhWZqP/giKJYjnsywWegSkE4cR02M=";
+  };
+
+  vendorHash = "sha256-lfmzPOu/OJ7wWnO2upkMmai9iI7HMEpAj7fSZU0jdUs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/jackchuka/mdschema/internal/version.Version=${finalAttrs.version}"
+    "-X=github.com/jackchuka/mdschema/internal/version.Commit=${finalAttrs.src.rev}"
+    "-X=github.com/jackchuka/mdschema/internal/version.Date=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A declarative schema-based Markdown validator that helps maintain consistent documentation structure across projects";
+    homepage = "https://github.com/jackchuka/mdschema";
+    changelog = "https://github.com/jackchuka/mdschema/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mdschema";
+  };
+})
