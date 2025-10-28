From: "PadowYT2" <me@padow.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pterodactyl-wings: init at 1.13.3
Date: Tue, 28 Oct 2025 18:25:38 +0000
Message-ID: <456521.patch.baabd9c99291@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521/commits/baabd9c99291aea8a98dd55037e7a4bd7f30d66d
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/pterodactyl-wings/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pt/pterodactyl-wings/package.nix

diff --git a/pkgs/by-name/pt/pterodactyl-wings/package.nix b/pkgs/by-name/pt/pterodactyl-wings/package.nix
new file mode 100644
index 000000000000..c4a3d8cfb027
--- /dev/null
+++ b/pkgs/by-name/pt/pterodactyl-wings/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "pterodactyl-wings";
+  version = "1.13.3";
+
+  src = fetchFromGitHub {
+    owner = "pterodactyl";
+    repo = "wings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-12nV7jFlVbjjZT3uFbYEhTyJcZe88FEQEguBkgcbHGI=";
+  };
+
+  vendorHash = "sha256-BtATik0egFk73SNhawbGnbuzjoZioGFWeA4gZOaofTI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/pterodactyl/wings/system.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Server control plane for Pterodactyl Panel";
+    homepage = "https://pterodactyl.io";
+    changelog = "https://github.com/pterodactyl/wings/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ padowyt2 ];
+    mainProgram = "wings";
+    platforms = lib.platforms.linux;
+  };
+})
