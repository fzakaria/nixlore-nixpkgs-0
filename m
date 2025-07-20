From: "miampf" <miampf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkrun-sev: fix build
Date: Sun, 20 Jul 2025 20:43:14 +0000
Message-ID: <427010.patch.0917eb297b98@nixpkgs.nixlore.dev>
In-Reply-To: <427010@nixpkgs.nixlore.dev>
References: <427010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427010/commits/0917eb297b988291be4f4e0d2a4dca595081f26c
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index 3f8f2c4e3895..8276a93ce909 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.RUSTFLAGS = toString (
     map (flag: "-C link-arg=" + flag) [
       "-Wl,--push-state,--no-as-needed"
-      "-lkrunfw"
+      (if sevVariant then "-lkrunfw-sev" else "-lkrunfw")
       "-Wl,--pop-state"
     ]
   );
