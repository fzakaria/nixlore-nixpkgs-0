From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] pfetch-rs: 2.11.1 -> 3.0.2
Date: Fri, 23 Oct 2026 07:24:20 +0000
Message-ID: <577695.patch.e929ea9eebc8@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/e929ea9eebc8d81b64e037f2029696c578b1308e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfetch-rs/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pf/pfetch-rs/package.nix b/pkgs/by-name/pf/pfetch-rs/package.nix
index eda0ab1a9cc4..12bb6313e7e5 100644
--- a/pkgs/by-name/pf/pfetch-rs/package.nix
+++ b/pkgs/by-name/pf/pfetch-rs/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
@@ -8,23 +9,34 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pfetch-rs";
-  version = "2.11.1";
+  version = "3.0.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Gobidev";
     repo = "pfetch-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kgoo8piv4pNqzw9zQSEj7POSK6l+0KMvaNbvMp+bpF8=";
+    hash = "sha256-RrsmCSoiTfdWOL0FLbKR8ZQyLMnEnY5fZ0S4pLbwvWY=";
   };
 
-  cargoHash = "sha256-36MjBzSzEOVaSnd6dTqYnV+Pi+5EDoUskkYsvYMGrgg=";
+  cargoHash = "sha256-65v8mNYa+zNbAkCQNWGpb9h0bSi66R4p6cKRZ6/wuaM=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
   doInstallCheck = true;
 
+  # The Nix build sandbox has no /etc/os-release
+  checkFlags = [
+    "--skip=separator_override"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Title renders "user@host", which libmacchina can't resolve in the sandbox
+    "--skip=info_filter"
+    "--skip=logo_override"
+    "--skip=raw_logo_from_stdin"
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
@@ -34,7 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/Gobidev/pfetch-rs";
     changelog = "https://github.com/Gobidev/pfetch-rs/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gobidev ];
+    maintainers = with lib.maintainers; [
+      gobidev
+      lonerOrz
+    ];
     mainProgram = "pfetch";
   };
 })
