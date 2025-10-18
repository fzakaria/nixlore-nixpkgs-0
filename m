From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl-compositor: fix build
Date: Sat, 18 Oct 2025 11:59:57 +0000
Message-ID: <453203.patch.5d6a87663686@nixpkgs.nixlore.dev>
In-Reply-To: <453203@nixpkgs.nixlore.dev>
References: <453203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453203/commits/5d6a876636863f66fd0a1bdeafc8c097b806db78
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owl-compositor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ow/owl-compositor/package.nix b/pkgs/by-name/ow/owl-compositor/package.nix
index 2ece27bf3218..06937ead954f 100644
--- a/pkgs/by-name/ow/owl-compositor/package.nix
+++ b/pkgs/by-name/ow/owl-compositor/package.nix
@@ -68,6 +68,9 @@ stdenv.mkDerivation {
     !stdenv.hostPlatform.isDarwin
   ) "-fobjc-runtime=gnustep-2.0";
 
+  # ld: Seat/OwlPointer.o: undefined reference to symbol 'round@@GLIBC_2.2.5'
+  env.NIX_LDFLAGS = "-lm";
+
   installPhase = ''
     runHook preInstall
 
