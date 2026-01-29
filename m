From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushellPlugins.clipboard: init at 0.110.0
Date: Thu, 29 Jan 2026 02:54:55 +0000
Message-ID: <484947.patch.fa1527c4d6ec@nixpkgs.nixlore.dev>
In-Reply-To: <484947@nixpkgs.nixlore.dev>
References: <484947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484947/commits/fa1527c4d6ec3eaf34e23df7b1c4340ff1844bec
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell-plugin-clipboard/package.nix   | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell-plugin-clipboard/package.nix

diff --git a/pkgs/by-name/nu/nushell-plugin-clipboard/package.nix b/pkgs/by-name/nu/nushell-plugin-clipboard/package.nix
new file mode 100644
index 000000000000..516739694433
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-clipboard/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_clipboard";
+  version = "0.110.0";
+
+  src = fetchFromGitHub {
+    owner = "fmotalleb";
+    repo = "nu_plugin_clipboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9SFQJJun/7Ze3+P4zNJu+U5VOjQiM5VfPieu+2fNIXA=";
+  };
+
+  cargoHash = "sha256-tJ+xxrQHvX2tk1CMSn1wL7VrnqA4znzaaBuD3oyrzx4=";
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = "A nushell plugin to copy text into clipboard or get text from it. supports json<->object/table conversion out of box";
+    homepage = "https://github.com/fmotalleb/nu_plugin_clipboard";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "nu_plugin_clipboard";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a94717248bc..209530820538 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9162,6 +9162,7 @@ with pkgs;
       inherit dbus;
     };
     skim = callPackage ../by-name/nu/nushell-plugin-skim/package.nix { };
+    clipboard = callPackage ../by-name/nu/nushell-plugin-clipboard/package.nix { };
     semver = callPackage ../by-name/nu/nushell-plugin-semver/package.nix { };
     hcl = callPackage ../by-name/nu/nushell-plugin-hcl/package.nix { };
     desktop_notifications =
