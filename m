From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-compose: init at 1.1.0
Date: Sat, 01 Aug 2026 14:15:34 +0000
Message-ID: <548097.patch.1bb0051667c7@nixpkgs.nixlore.dev>
In-Reply-To: <548097@nixpkgs.nixlore.dev>
References: <548097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548097/commits/1bb0051667c744a4f91bb3a856619e56cd8969df
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 pkgs/by-name/in/incus-compose/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/in/incus-compose/package.nix

diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
new file mode 100644
index 000000000000..aea381597eb3
--- /dev/null
+++ b/pkgs/by-name/in/incus-compose/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "incus-compose";
+  version = "1.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lxc";
+    repo = "incus-compose";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MrVqFs7+0aeOe+SizykVAMkNlrGM/SKWY+GUWHG9xQU=";
+  };
+
+  vendorHash = "sha256-KnQQX66X41cMv3+gu+IsPE5St47SGr6i2Y/gUFpIjmQ=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/lxc/incus-compose/cmd/incus-compose/version.Version=${finalAttrs.version}"
+    "-X=github.com/lxc/incus-compose/cmd/incus-compose/DefaultHealthdImage=ghcr.io/lxc/incus-compose/ic-healthd:${finalAttrs.version}"
+  ];
+
+  # tests need an incus daemon running
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bring the familiar Docker Compose workflow to Incus — run compose.yaml files natively on Incus";
+    homepage = "https://github.com/lxc/incus-compose";
+    changelog = "https://github.com/lxc/incus-compose/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.lxc ];
+    platforms = lib.platforms.linux;
+    mainProgram = "incus-compose";
+  };
+})
