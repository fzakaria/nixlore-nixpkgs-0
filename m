From: "LazyStability" <LazilyStable@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pass-otp: 1.2.0 -> unstable-2026-05-12
Date: Tue, 26 May 2026 11:32:04 +0000
Message-ID: <524417.patch.2d1db8a2fd70@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417/commits/2d1db8a2fd70c252c73bd541e72bd8daa0c8264d
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass/extensions/otp.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/pass/extensions/otp.nix b/pkgs/by-name/pa/pass/extensions/otp.nix
index 783334b412bd..37d4a57bd9b7 100644
--- a/pkgs/by-name/pa/pass/extensions/otp.nix
+++ b/pkgs/by-name/pa/pass/extensions/otp.nix
@@ -5,15 +5,15 @@
   oath-toolkit,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pass-otp";
-  version = "1.2.0";
+  version = "unstable-2026-05-12";
 
   src = fetchFromGitHub {
     owner = "tadfisher";
     repo = "pass-otp";
-    rev = "v${version}";
-    sha256 = "0cpqrf3939hcvwg7sd8055ghc8x964ilimlri16czzx188a9jx9v";
+    rev = "7bb50dbc4b6073f12f40be66a5ee371b9652a646";
+    sha256 = "sha256-dmdZIuDZQLIF7T3crLKQeQ6bqZtb6Wd+Fd5Z7aY0Azc=";
   };
 
   buildInputs = [ oath-toolkit ];
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   patchPhase = ''
-    sed -i -e 's|OATH=\$(which oathtool)|OATH=${oath-toolkit}/bin/oathtool|' otp.bash
+    sed -i -e 's|OATH=\$(command -v oathtool)|OATH=${oath-toolkit}/bin/oathtool|' otp.bash
   '';
 
   installFlags = [
