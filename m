From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rayfish: init at 0.2.0
Date: Sat, 11 Jul 2026 14:48:11 +0000
Message-ID: <540771.patch.fb31373a49c5@nixpkgs.nixlore.dev>
In-Reply-To: <540771@nixpkgs.nixlore.dev>
References: <540771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540771/commits/fb31373a49c54f629fce05420d8b905be5aac645
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayfish/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ra/rayfish/package.nix

diff --git a/pkgs/by-name/ra/rayfish/package.nix b/pkgs/by-name/ra/rayfish/package.nix
new file mode 100644
index 000000000000..446685b33ca2
--- /dev/null
+++ b/pkgs/by-name/ra/rayfish/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rayfish";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rayfish";
+    repo = "rayfish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y9XQt6HhGWXI7Uwpw4TjqMavqEE/+pa0gEhQ0Gh/SqM=";
+  };
+
+  cargoHash = "sha256-mh4lGbI3GUH32vf0FwVqyh737gCM7nEphQJr1rQed48=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "P2P mesh VPN powered by iroh";
+    longDescription = ''
+      Rayfish is a peer-to-peer mesh VPN that lets your laptop, phone, server, and
+      your friends' machines talk to each other as if they were all plugged into the
+      same router, even when they're scattered across the world behind different NATs.
+    '';
+    homepage = "https://rayfish.xyz";
+    changelog = "https://github.com/rayfish/rayfish/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "rayfish";
+  };
+})
