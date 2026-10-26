From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] rex: enable structuredAttrs, use --replace-fail
Date: Mon, 26 Oct 2026 11:58:40 +0000
Message-ID: <579193.patch.0a152addfc84@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/0a152addfc84a4351be8c37a227bcd5e8fc7bee4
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
