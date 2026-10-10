From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zonetimeline-tui: Init at 0.4.1
Date: Sat, 10 Oct 2026 13:40:00 +0000
Message-ID: <572493.patch.a8c2148cefc3@nixpkgs.nixlore.dev>
In-Reply-To: <572493@nixpkgs.nixlore.dev>
References: <572493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572493/commits/a8c2148cefc3bdc3b9b68f303fcee983f2ee219f
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zonetimeline-tui/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/zo/zonetimeline-tui/package.nix

diff --git a/pkgs/by-name/zo/zonetimeline-tui/package.nix b/pkgs/by-name/zo/zonetimeline-tui/package.nix
new file mode 100644
index 000000000000..f07ca1dd125d
--- /dev/null
+++ b/pkgs/by-name/zo/zonetimeline-tui/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zonetimeline-tui";
+  version = "0.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "findyourexit";
+    repo = "zonetimeline-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xOaj0GvGaLLSUb4+raiZSv0ZWuFBsw7EjlrFollOBvw=";
+  };
+
+  cargoHash = "sha256-3K4IQmhPm0ov+fUP4SZ8HKAroWBvwtsMAmjfMPm4X0g=";
+
+  checkFlags = [
+    # Needs access to the machine's /etc/localtime.
+    "--skip=display_label_for_local_resolves_iana_name_with_suffix"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A terminal tool for visually comparing time zones — built for distributed teams";
+    longDescription = ''
+      See at a glance where working hours overlap across zones, find meeting slots without mental arithmetic, and manage your zone list interactively.
+      Ships as a single binary with both a rich TUI and a plain-text mode for scripts and pipes.
+    '';
+    homepage = "https://github.com/findyourexit/zonetimeline-tui";
+    changelog = "https://github.com/findyourexit/zonetimeline-tui/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      adda
+    ];
+    mainProgram = "ztl";
+  };
+})
