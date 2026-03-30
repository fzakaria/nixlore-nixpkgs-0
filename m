From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sftpgo-plugin-auth: init at 1.0.14
Date: Mon, 30 Mar 2026 04:31:20 +0000
Message-ID: <504886.patch.949b1b2b36c6@nixpkgs.nixlore.dev>
In-Reply-To: <504886@nixpkgs.nixlore.dev>
References: <504886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504886/commits/949b1b2b36c67d9907ecf52912dbd24d28fd9b77
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sf/sftpgo-plugin-auth/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sf/sftpgo-plugin-auth/package.nix

diff --git a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
new file mode 100644
index 000000000000..27eed8123550
--- /dev/null
+++ b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
@@ -0,0 +1,40 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "sftpgo-plugin-auth";
+  version = "1.0.14";
+
+  src = fetchFromGitHub {
+    owner = "sftpgo";
+    repo = "sftpgo-plugin-auth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Aw9n4CBmsWEqhNol5Ge/Ae5uaZn4zp6sIc8N6L724H4=";
+  };
+
+  vendorHash = "sha256-ZCkKr0hpHx37T9DfaYev9jxkpNcDPF9R0YsCkw2/pA8=";
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-X github.com/sftpgo/sftpgo-plugin-auth/cmd.commitHash=${finalAttrs.src.rev}"
+  ];
+
+  subPackages = [ "." ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/sftpgo/sftpgo-plugin-auth";
+    changelog = "https://github.com/sftpgo/sftpgo-plugin-auth/releases/tag/${finalAttrs.src.tag}";
+    description = "LDAP/Active Directory authentication for SFTPGo";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ connor-grady ];
+    mainProgram = "sftpgo-plugin-auth";
+    platforms = lib.platforms.unix;
+  };
+})
