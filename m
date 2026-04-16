From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stremio-linux-shell: add `meta.sourceProvenance`
Date: Thu, 16 Apr 2026 22:13:31 +0000
Message-ID: <510722.patch.1b291ded6f91@nixpkgs.nixlore.dev>
In-Reply-To: <510722@nixpkgs.nixlore.dev>
References: <510722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510722/commits/1b291ded6f91b4f295185cdc80b87a1299ba6603
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 3b82f29fe336..4280c61173ad 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -135,6 +135,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # server.js is unfree
       unfree
     ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      obfuscatedCode # server.js
+    ];
     maintainers = with lib.maintainers; [ thunze ];
     platforms = lib.platforms.linux;
     mainProgram = "stremio";
