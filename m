From: "Tony Zorman" <mail@tony-zorman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goal: init at 1.7.0
Date: Fri, 17 Apr 2026 06:17:01 +0000
Message-ID: <510789.patch.9f035d2d7146@nixpkgs.nixlore.dev>
In-Reply-To: <510789@nixpkgs.nixlore.dev>
References: <510789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510789/commits/9f035d2d714650d5ffcfbb256df1cf1c3f36b913
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goal/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/go/goal/package.nix

diff --git a/pkgs/by-name/go/goal/package.nix b/pkgs/by-name/go/goal/package.nix
new file mode 100644
index 000000000000..857dd7a4ff9e
--- /dev/null
+++ b/pkgs/by-name/go/goal/package.nix
@@ -0,0 +1,40 @@
+{
+  buildGoModule,
+  fetchFromCodeberg,
+  installShellFiles,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "goal";
+  version = "1.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "anaseto";
+    repo = "goal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OZtAJmIhdQIyfUDU8D4Hb7k4YQrWSwhpQuRAwOGkNKg=";
+  };
+
+  vendorHash = null;
+  subPackages = [ "cmd/goal" ];
+  tags = [ "full" ];
+
+  postInstall = ''
+    installManPage docs/goal.1
+  '';
+  nativeBuildInputs = [ installShellFiles ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Embeddable array programming language";
+    homepage = "https://codeberg.org/anaseto/goal";
+    changelog = "https://codeberg.org/anaseto/goal/src/tag/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.slotThe ];
+    mainProgram = "goal";
+  };
+})
