From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kord: fix build by using rustix's libc backend
Date: Thu, 19 Nov 2026 23:32:38 +0000
Message-ID: <590662.patch.8c7247e1ebbe@nixpkgs.nixlore.dev>
In-Reply-To: <590662@nixpkgs.nixlore.dev>
References: <590662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590662/commits/8c7247e1ebbe0ca592040e6e69b8587b874d6950
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kord/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kord/package.nix b/pkgs/by-name/ko/kord/package.nix
index bff91f9bb568..eec2641eab96 100644
--- a/pkgs/by-name/ko/kord/package.nix
+++ b/pkgs/by-name/ko/kord/package.nix
@@ -12,8 +12,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kord";
   version = "0.6.1";
 
-  # kord depends on nightly features
-  env.RUSTC_BOOTSTRAP = 1;
+  env = {
+    # kord depends on nightly features
+    RUSTC_BOOTSTRAP = 1;
+    # linux_raw backend of rustix < 1.1.5 fails on recent rustc, use its libc backend instead
+    RUSTFLAGS = "--cfg=rustix_use_libc";
+  };
 
   src = fetchFromGitHub {
     owner = "twitchax";
