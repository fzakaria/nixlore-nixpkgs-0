From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hid-ite8291r3: add updateScript
Date: Fri, 14 Nov 2025 16:15:01 +0000
Message-ID: <461621.patch.a7265f5f7e9d@nixpkgs.nixlore.dev>
In-Reply-To: <461621@nixpkgs.nixlore.dev>
References: <461621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461621/commits/a7265f5f7e9de9394b645dea34e62db40ed43bc7
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, the package is broken for kernels >= 6.15 until
the following commit is merged:

https://github.com/pobrn/hid-ite8291r3/commit/961702de7d80609a2a21567e44dd2fe860b96c87
---
 pkgs/os-specific/linux/hid-ite8291r3/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/hid-ite8291r3/default.nix b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
index e3d4fc23c620..478f79fa4b94 100644
--- a/pkgs/os-specific/linux/hid-ite8291r3/default.nix
+++ b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     description = "Linux driver for the ITE 8291 RGB keyboard backlight controller";
     homepage = "https://github.com/pobrn/hid-ite8291r3/";
