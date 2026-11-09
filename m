From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4ti2: fix static builds
Date: Mon, 09 Nov 2026 16:45:23 +0000
Message-ID: <585571.patch.e9a9a4dd9b43@nixpkgs.nixlore.dev>
In-Reply-To: <585571@nixpkgs.nixlore.dev>
References: <585571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585571/commits/e9a9a4dd9b431857808dc06fb140c326021dd318
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_4/_4ti2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
index 5417b0326881..ad0e262ff1ff 100644
--- a/pkgs/by-name/_4/_4ti2/package.nix
+++ b/pkgs/by-name/_4/_4ti2/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "CHECK_TRAPV" ""
   '';
 
+  # passing --build messes with static builds
+  configurePlatforms = [ "host" ];
+
   nativeBuildInputs = [
     autoreconfHook
   ];
