From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-components.mass-queue: restrict updates to release versions
Date: Thu, 29 Oct 2026 15:34:40 +0000
Message-ID: <580558.patch.a3f29677925a@nixpkgs.nixlore.dev>
In-Reply-To: <580558@nixpkgs.nixlore.dev>
References: <580558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580558/commits/a3f29677925ac8619a401ec4a44a12c166bdae8c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mass-queue/package.nix  | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 566ad168663d..51098e65ed44 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildHomeAssistantComponent,
   music-assistant-client,
+  nix-update-script,
 }:
 
 buildHomeAssistantComponent rec {
@@ -26,6 +27,10 @@ buildHomeAssistantComponent rec {
   # tests are being fixed in https://github.com/droans/mass_queue/pull/107
   doCheck = false;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
+
   meta = {
     changelog = "https://github.com/droans/mass_queue/releases/tag/${src.tag}";
     description = "Actions to control player queues for Music Assistant";
