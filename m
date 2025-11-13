From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlock: enable versionCheckPhase
Date: Thu, 13 Nov 2025 21:48:53 +0000
Message-ID: <461377.patch.4aef50732c8f@nixpkgs.nixlore.dev>
In-Reply-To: <461377@nixpkgs.nixlore.dev>
References: <461377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461377/commits/4aef50732c8ff92890f46851a17dbec853ebe9cd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlock/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
index 24d7462a648a..d6273ae934cf 100644
--- a/pkgs/by-name/wl/wlock/package.nix
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -8,6 +8,7 @@
   wayland-protocols,
   libxkbcommon,
   libxcrypt,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -46,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     ("WAYLAND_SCANNER=" + lib.getExe wayland-scanner)
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
