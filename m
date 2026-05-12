From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: increase maxSilent timeout
Date: Tue, 12 May 2026 09:59:59 +0000
Message-ID: <519323.patch.51020d4176b6@nixpkgs.nixlore.dev>
In-Reply-To: <519323@nixpkgs.nixlore.dev>
References: <519323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519323/commits/51020d4176b64b422546cc8c68d536a425ecb52f
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra occasionally fails x86_64-darwin builds with a timeout on rusty-v8
or deno. Just give them some more time to complete. Both packages have
the majority of their time without log output, hence increasing
maxSilent should help.
---
 pkgs/by-name/de/deno/package.nix          | 1 +
 pkgs/by-name/de/deno/rusty-v8/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index bcc620b3d62d..76d8246e3bc0 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -267,6 +267,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ofalvai
       mynacol
     ];
+    maxSilent = 14400; # 4h, double the default of 7200s; sometimes needed for x86_64-darwin on hydra
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index 725ecebed0b3..a322559768bf 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -174,6 +174,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/denoland/rusty_v8";
     license = lib.licenses.mit;
     maintainers = deno.meta.maintainers;
+    maxSilent = 14400; # 4h, double the default of 7200s; sometimes needed for x86_64-darwin on hydra
     platforms = deno.meta.platforms;
   };
 })
