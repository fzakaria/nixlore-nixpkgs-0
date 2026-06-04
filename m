From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] pigz: enable `strictDeps` & `__structuredAttrs`
Date: Thu, 04 Jun 2026 20:17:32 +0000
Message-ID: <528109.patch.33394080e7ae@nixpkgs.nixlore.dev>
In-Reply-To: <528109@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109/commits/33394080e7aef8f364d29ff304408d6d4f971313
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
index 099cea1f30b0..bf8de155a7f6 100644
--- a/pkgs/by-name/pi/pigz/package.nix
+++ b/pkgs/by-name/pi/pigz/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-PzdxyO4mCg2jE/oBk1MH+NUdWM95wIIIbncBg71BkmQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   enableParallelBuilding = true;
 
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux util-linux;
