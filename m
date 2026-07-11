From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndstrim-rs: renamed from ndstrim
Date: Sat, 11 Jul 2026 12:22:21 +0000
Message-ID: <540736.patch.467d388060a2@nixpkgs.nixlore.dev>
In-Reply-To: <540736@nixpkgs.nixlore.dev>
References: <540736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540736/commits/467d388060a2c8708d1d09a0fea37344de3894c8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndstrim-rs/package.nix | 29 ++++++++++++++++++++++++++
 pkgs/by-name/nd/ndstrim/package.nix    | 29 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 30 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/nd/ndstrim-rs/package.nix
 delete mode 100644 pkgs/by-name/nd/ndstrim/package.nix

diff --git a/pkgs/by-name/nd/ndstrim-rs/package.nix b/pkgs/by-name/nd/ndstrim-rs/package.nix
new file mode 100644
index 000000000000..e51eaf195a70
--- /dev/null
+++ b/pkgs/by-name/nd/ndstrim-rs/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ndstrim-rs";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Nemris";
+    repo = "ndstrim-rs";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KgtejBbFg6+klc8OpCs1CIb+7uVPCtP0/EM671vxauk=";
+  };
+
+  cargoHash = "sha256-wRMMWeZDk9Xt3263pq20Qioy1x8egiPhuoPxmpNTq8M=";
+
+  meta = {
+    description = "Trim the excess padding found in Nintendo DS(i) ROMs";
+    homepage = "https://github.com/Nemris/ndstrim-rs";
+    changelog = "https://github.com/Nemris/ndstrim-rs/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ thiagokokada ];
+    mainProgram = "ndstrim";
+  };
+})
diff --git a/pkgs/by-name/nd/ndstrim/package.nix b/pkgs/by-name/nd/ndstrim/package.nix
deleted file mode 100644
index 5a081cc270fd..000000000000
--- a/pkgs/by-name/nd/ndstrim/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "ndstrim";
-  version = "0.2.1";
-
-  src = fetchFromGitHub {
-    owner = "Nemris";
-    repo = "ndstrim";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-KgtejBbFg6+klc8OpCs1CIb+7uVPCtP0/EM671vxauk=";
-  };
-
-  cargoHash = "sha256-wRMMWeZDk9Xt3263pq20Qioy1x8egiPhuoPxmpNTq8M=";
-
-  meta = {
-    description = "Trim the excess padding found in Nintendo DS(i) ROMs";
-    homepage = "https://github.com/Nemris/ndstrim";
-    changelog = "https://github.com/Nemris/ndstrim/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ thiagokokada ];
-    mainProgram = "ndstrim";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c7589389c542..430a151fb473 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1588,6 +1588,7 @@ mapAliases {
   nats-streaming-server = throw "'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023"; # Added 2025-10-13
   ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu'"; # Converted to throw 2025-10-27
   ndjbdns = throw "'ndjbdns' has been removed as it has been pulled upstream"; # Added 2025-12-18
+  ndstrim = ndstrim-rs; # Added 2026-07-11
   near-cli = throw "'near-cli' has been removed as upstream has deprecated it and archived the source code repo"; # Added 2025-11-10
   neardal = throw "neardal has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   nekoray = lib.warnOnInstantiate "nekoray has been renamed to throne" throne; # Added 2025-11-10
