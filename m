From: "Kaveh Ranjbar" <kaveh@kaveh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper: init at 0.128.0
Date: Thu, 02 Jul 2026 19:48:58 +0000
Message-ID: <537919.patch.601e9d176cf4@nixpkgs.nixlore.dev>
In-Reply-To: <537919@nixpkgs.nixlore.dev>
References: <537919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537919/commits/601e9d176cf498bbd3807a7845dd9d5cc5645291
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Opus 4.8)
---
 maintainers/maintainer-list.nix     |  6 ++++
 pkgs/by-name/wh/whisper/package.nix | 44 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 -
 3 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/wh/whisper/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bcb3219ebeca..6414e7d994ad 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14093,6 +14093,12 @@
     githubId = 6544084;
     name = "Kai Harries";
   };
+  kakooch = {
+    email = "kaveh@kaveh.org";
+    github = "kakooch";
+    githubId = 2082821;
+    name = "Kaveh Ranjbar";
+  };
   kalbasit = {
     email = "wael.nasreddine@gmail.com";
     matrix = "@kalbasit:matrix.org";
diff --git a/pkgs/by-name/wh/whisper/package.nix b/pkgs/by-name/wh/whisper/package.nix
new file mode 100644
index 000000000000..a7beadbc03c2
--- /dev/null
+++ b/pkgs/by-name/wh/whisper/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "whisper";
+  version = "0.128.0";
+
+  src = fetchFromGitHub {
+    owner = "whisper-sec";
+    repo = "whisper-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wcdwr6ROEqo6Vl5eH8LQc9f3yQHSj+70A6RmoOB4Seg=";
+  };
+
+  vendorHash = "sha256-6uJxbARrRD/QaTMymqrM4PziAgH/VrWSW3BbWJabH0Q=";
+
+  subPackages = [ "cmd/whisper" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/whisper-sec/whisper-cli/internal/cli.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Give your agent a real, routable IPv6 identity on the Whisper network";
+    homepage = "https://whisper.online";
+    changelog = "https://github.com/whisper-sec/whisper-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "whisper";
+    maintainers = with lib.maintainers; [ kakooch ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09eb7d582112..4727038fda6a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2357,7 +2357,6 @@ mapAliases {
   welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
   whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
-  whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
   win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
