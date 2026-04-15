From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/by-name/gr/gridix: init at 5.0.0
Date: Wed, 15 Apr 2026 02:09:50 +0000
Message-ID: <510152.patch.aac511c8c941@nixpkgs.nixlore.dev>
In-Reply-To: <510152@nixpkgs.nixlore.dev>
References: <510152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510152/commits/aac511c8c941891ef6f3ffb50843e28e43074505
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++
 pkgs/by-name/gr/gridix/package.nix | 55 ++++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gr/gridix/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c34e90d5dc0f..30ca77912fe5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17077,6 +17077,12 @@
     githubId = 2971615;
     name = "Marius Bergmann";
   };
+  mcbsmartboy = {
+    email = "mcb2720838051@gmail.com";
+    github = "MCB-SMART-BOY";
+    githubId = 177301053;
+    name = "mcb";
+  };
   mccartykim = {
     email = "mccartykim@zoho.com";
     github = "mccartykim";
diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
new file mode 100644
index 000000000000..0a5755e5b21a
--- /dev/null
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  openssl,
+  xdotool,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gridix";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "MCB-SMART-BOY";
+    repo = "Gridix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nDWxAujkUpTmQx6OfnpeBlqRYJ2XeWIj8jeU7A+Itik=";
+  };
+
+  cargoHash = "sha256-cm63ebYDAcWlMXVBuN2qm3eXQG0tFlxyKj0sF89Eil4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    openssl
+    xdotool
+  ];
+
+  preCheck = ''
+    export RUST_TEST_THREADS=1
+  '';
+
+  meta = {
+    description = "Fast, secure database management tool with Helix/Vim keybindings";
+    longDescription = ''
+      Gridix is a keyboard-driven database management tool supporting SQLite,
+      PostgreSQL, and MySQL. Features include SSH tunneling, SSL/TLS encryption,
+      AES-256-GCM encrypted password storage, 19 built-in themes, and Helix/Vim-style
+      keybindings for efficient navigation and editing.
+    '';
+    homepage = "https://github.com/MCB-SMART-BOY/Gridix";
+    changelog = "https://github.com/MCB-SMART-BOY/Gridix/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mcbsmartboy ];
+    mainProgram = "gridix";
+    platforms = lib.platforms.linux;
+  };
+})
