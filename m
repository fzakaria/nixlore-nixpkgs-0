From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rex: enable structuredAttrs, use --replace-fail
Date: Thu, 22 Oct 2026 10:09:21 +0000
Message-ID: <577269.patch.81de5746c1b5@nixpkgs.nixlore.dev>
In-Reply-To: <577269@nixpkgs.nixlore.dev>
References: <577269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577269/commits/81de5746c1b50aa5e64c14892775492e039d2e9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rex/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rex/package.nix b/pkgs/by-name/re/rex/package.nix
index f8deebd39437..8a700adb1ae3 100644
--- a/pkgs/by-name/re/rex/package.nix
+++ b/pkgs/by-name/re/rex/package.nix
@@ -98,12 +98,14 @@ perlPackages.buildPerlPackage rec {
   fixupPhase = ''
     for sh in bash zsh; do
       substituteInPlace ./share/rex-tab-completion.$sh \
-        --replace 'perl' "${pkgs.perl.withPackages (ps: [ ps.YAML ])}/bin/perl"
+        --replace-fail 'perl' "${pkgs.perl.withPackages (ps: [ ps.YAML ])}/bin/perl"
     done
     installShellCompletion --name _rex --zsh ./share/rex-tab-completion.zsh
     installShellCompletion --name rex --bash ./share/rex-tab-completion.bash
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.rexify.org";
     description = "Friendly automation framework";
