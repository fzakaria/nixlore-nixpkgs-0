From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-wizard: init at 0.4.0
Date: Wed, 01 Jul 2026 20:08:30 +0000
Message-ID: <537559.patch.8f550af04e1e@nixpkgs.nixlore.dev>
In-Reply-To: <537559@nixpkgs.nixlore.dev>
References: <537559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537559/commits/8f550af04e1e04ab212ffc9395aca410eecabbd1
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-wizard/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-wizard/package.nix

diff --git a/pkgs/by-name/ni/nixos-wizard/package.nix b/pkgs/by-name/ni/nixos-wizard/package.nix
new file mode 100644
index 000000000000..81dd159621f0
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-wizard/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nixos-wizard";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "km-clay";
+    repo = "nixos-wizard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QhdZjyiy9zV0Sz7nkBHTlu3nmDfmgdKEc0ulxLFmfoU=";
+  };
+
+  cargoHash = "sha256-RgHobA+qw/2wC9MTGIXVe9E/UqK7rqnHTCDPHqV3jb0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI installer for NixOS";
+    homepage = "https://github.com/km-clay/nixos-wizard";
+    changelog = "https://github.com/km-clay/nixos-wizard/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "nixos-wizard";
+  };
+})
