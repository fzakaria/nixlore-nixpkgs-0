From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: enable structuredAttrs
Date: Thu, 26 Nov 2026 19:53:18 +0000
Message-ID: <593798.patch.e5dbda3dac18@nixpkgs.nixlore.dev>
In-Reply-To: <593798@nixpkgs.nixlore.dev>
References: <593798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593798/commits/e5dbda3dac186c360afbf35b786bf3724e18fda0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index 5437b47dc3b2..543af10f9a83 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -127,6 +127,8 @@ stdenv.mkDerivation (finalAttrs: {
   # On Hydra the *-linux tests are very flaky.  Maybe they're sensitive to load.
   doCheck = stdenv.hostPlatform.isDarwin;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Rich and powerful protocol-independent mail framework";
 
