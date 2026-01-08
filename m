From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.bc-ispell: fix build with gcc15
Date: Thu, 08 Jan 2026 09:45:48 +0000
Message-ID: <478015.patch.db7bae4a7743@nixpkgs.nixlore.dev>
In-Reply-To: <478015@nixpkgs.nixlore.dev>
References: <478015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478015/commits/db7bae4a774335adf313ad8bf403dc12578f845b
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/linphone/bc-ispell/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
index 69c8fc8fcf8d..d03f01d4957a 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   meta = {
     description = "Interactive spelling checker";
     homepage = "https://gitlab.linphone.org/BC/public/external/ispell";
