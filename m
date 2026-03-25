From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmbasic: fix build
Date: Wed, 25 Mar 2026 01:34:28 +0000
Message-ID: <503211.patch.b0900bad2ea9@nixpkgs.nixlore.dev>
In-Reply-To: <503211@nixpkgs.nixlore.dev>
References: <503211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503211/commits/b0900bad2ea931a4df8859fd283e4fc3359dfea5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbmbasic/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cb/cbmbasic/package.nix b/pkgs/by-name/cb/cbmbasic/package.nix
index 38fd85923edc..f6019dae8d97 100644
--- a/pkgs/by-name/cb/cbmbasic/package.nix
+++ b/pkgs/by-name/cb/cbmbasic/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aA/ivRap+aDd2wi6KWXam9eP/21lOn6OWTeZ4i/S9Bs=";
   };
 
+  postPatch = ''
+    substituteInPlace cbmbasic.c \
+      --replace-fail "typedef unsigned char bool;" ""
+  '';
+
   installPhase = ''
     runHook preInstall
 
