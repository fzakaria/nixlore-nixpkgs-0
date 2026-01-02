From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] furtherance: add update script
Date: Fri, 02 Jan 2026 16:10:06 +0000
Message-ID: <476266.patch.4176413b288b@nixpkgs.nixlore.dev>
In-Reply-To: <476266@nixpkgs.nixlore.dev>
References: <476266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476266/commits/4176413b288b22ae29954ea98699b3a22b74169c
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/furtherance/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index a712f87b009c..63acc96372e8 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   fontconfig,
   libxkbcommon,
+  nix-update-script,
   openssl,
   pkg-config,
   xorg,
@@ -56,6 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Track your time without being tracked";
     mainProgram = "furtherance";
