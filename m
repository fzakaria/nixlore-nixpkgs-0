From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] badvpn: enable strictDeps
Date: Mon, 23 Nov 2026 15:08:37 +0000
Message-ID: <592153.patch.56740153353f@nixpkgs.nixlore.dev>
In-Reply-To: <592153@nixpkgs.nixlore.dev>
References: <592153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592153/commits/56740153353fc8ede6f2d8daa24792734f8ab08b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badvpn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/badvpn/package.nix b/pkgs/by-name/ba/badvpn/package.nix
index 380318a30efc..351ebbb3f3a0 100644
--- a/pkgs/by-name/ba/badvpn/package.nix
+++ b/pkgs/by-name/ba/badvpn/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE="
     "-DCMAKE_C_FLAGS=-O3 ${lib.optionalString (!debug) "-DNDEBUG"}"
