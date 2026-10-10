From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype: provide pactl for audio ducking
Date: Sat, 10 Oct 2026 19:26:41 +0000
Message-ID: <572578.patch.23d223d9495f@nixpkgs.nixlore.dev>
In-Reply-To: <572578@nixpkgs.nixlore.dev>
References: <572578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572578/commits/23d223d9495f66caa44849b821b7c13d12ca4f26
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Voxtype uses pactl for media ducking and volume restoration. Add
pulseaudio to the runtime wrapper so it works without a user-installed
pactl executable.

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 pkgs/by-name/vo/voxtype/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 89f707c104a5..72f4c750df3b 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -19,6 +19,7 @@
   libnotify,
   openssl,
   pciutils,
+  pulseaudio,
   wl-clipboard,
   wtype,
   which,
@@ -154,6 +155,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         (lib.makeBinPath (
           [
             libnotify
+            pulseaudio # pactl for media ducking
             which
           ]
           ++ lib.optionals vulkanSupport [
