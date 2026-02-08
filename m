From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inxi: run {pre,post}Install hooks
Date: Sun, 08 Feb 2026 15:33:08 +0000
Message-ID: <488373.patch.876435e90be7@nixpkgs.nixlore.dev>
In-Reply-To: <488373@nixpkgs.nixlore.dev>
References: <488373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488373/commits/876435e90be78cda321e2f027df8cbba9daf3c1d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inxi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index 94c2680b1c79..edb89c59524d 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -80,11 +80,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ perl ];
 
   installPhase = ''
+    runHook preInstall
+
     installBin inxi
     wrapProgram $out/bin/inxi \
       --set PERL5LIB "${perlPackages.makePerlPath (with perlPackages; [ CpanelJSONXS ])}" \
       ${prefixPath programs}
     installManPage inxi.1
+
+    runHook postInstall
   '';
 
   outputs = [
