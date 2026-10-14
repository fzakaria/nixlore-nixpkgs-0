From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.XMLTwig: fix cross-compiled xml_grep interpreter
Date: Wed, 14 Oct 2026 19:56:26 +0000
Message-ID: <574123.patch.9713fe225afd@nixpkgs.nixlore.dev>
In-Reply-To: <574123@nixpkgs.nixlore.dev>
References: <574123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574123/commits/9713fe225afd3939d85e982533aa207454e7fb47
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the installed utility's existing store shebang using the host
Perl interpreter. Source patching needs build-machine miniperl, but that
interpreter must not remain in the copied executable.

Keep native derivations unchanged and add an interpreter-path check
that reads target files without executing them.

Assisted-by: OpenAI Codex (GPT-6)
Signed-off-by: IanHollow <72767437+IanHollow@users.noreply.github.com>
---
 pkgs/top-level/perl-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index adcc3d0b9898..9776183ce618 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39363,9 +39363,20 @@ with self;
     postInstall = ''
       mkdir -p $out/bin
       cp tools/xml_grep/xml_grep $out/bin
+    ''
+    + lib.optionalString (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) ''
+      # The source shebang uses build-time miniperl when cross-compiling.
+      patchShebangs --host --update "$out/bin/xml_grep"
     '';
     propagatedBuildInputs = [ XMLParser ];
     doCheck = false; # requires lots of extra packages
+    passthru.tests.runtimeInterpreter =
+      buildPackages.runCommand "xml-twig-runtime-interpreter-check" { }
+        ''
+          IFS= read -r shebang < ${XMLTwig}/bin/xml_grep
+          test "$shebang" = "#!${perl}/bin/perl -w"
+          touch "$out"
+        '';
     meta = {
       description = "Perl module for processing huge XML documents in tree mode";
       license = with lib.licenses; [
