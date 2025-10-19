From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resetti: init at 0.7.0
Date: Sun, 19 Oct 2025 01:17:04 +0000
Message-ID: <453390.patch.4adac0cb06ce@nixpkgs.nixlore.dev>
In-Reply-To: <453390@nixpkgs.nixlore.dev>
References: <453390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453390/commits/4adac0cb06ce03e15ac9b371f6dda4a07d9c0b5d
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resetti/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/re/resetti/package.nix

diff --git a/pkgs/by-name/re/resetti/package.nix b/pkgs/by-name/re/resetti/package.nix
new file mode 100644
index 000000000000..d5de305490da
--- /dev/null
+++ b/pkgs/by-name/re/resetti/package.nix
@@ -0,0 +1,41 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "resetti";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "tesselslate";
+    repo = "resetti";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H4LkXTjXCuOUB9x24lEc4ofCKkAn1Eac2zMPIAgxkSE=";
+  };
+
+  vendorHash = "sha256-lhcCN5r1TSB95Y0pEoKAvftR0DMxtII3g+YOKT8I1qk=";
+
+  ldflags = [ "-s" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "XDG_DATA_HOME" ];
+  preVersionCheck = "XDG_DATA_HOME=/tmp";
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility macros for Minecraft speedrunning";
+    homepage = "https://github.com/tesselslate/resetti";
+    changelog = "https://github.com/tesselslate/resetti/releases/tag/${finalAttrs.src.tag}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jess ];
+    mainProgram = "resetti";
+  };
+})
