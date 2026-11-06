From: "Connor Alecks" <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kino-tui: init at 0.7.1
Date: Fri, 06 Nov 2026 05:13:48 +0000
Message-ID: <583870.patch.34d82d9b9316@nixpkgs.nixlore.dev>
In-Reply-To: <583870@nixpkgs.nixlore.dev>
References: <583870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583870/commits/34d82d9b93163f990f8e2765523c186313454b7e
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kino-tui/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ki/kino-tui/package.nix

diff --git a/pkgs/by-name/ki/kino-tui/package.nix b/pkgs/by-name/ki/kino-tui/package.nix
new file mode 100644
index 000000000000..e3a8589cd989
--- /dev/null
+++ b/pkgs/by-name/ki/kino-tui/package.nix
@@ -0,0 +1,46 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "kino-tui";
+  version = "0.7.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mmcdole";
+    repo = "kino";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sVfEqICSo0ZYH0kUnRNQJRUStlfyk4E0JFgchSwm7YM=";
+  };
+
+  vendorHash = "sha256-XNuGyFn1NEfffKA19NhMeXWRpSnoWp17NTlL2m1xqW0=";
+
+  subPackages = [ "cmd/kino" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal client for browsing and playing Plex or Jellyfin media";
+    homepage = "https://github.com/mmcdole/kino";
+    changelog = "https://github.com/mmcdole/kino/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "kino";
+    maintainers = with lib.maintainers; [
+      notaclementine
+    ];
+  };
+})
