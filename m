From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perl-language-server: init at 2.6.2
Date: Fri, 27 Feb 2026 19:01:32 +0000
Message-ID: <494908.patch.bde318a7e005@nixpkgs.nixlore.dev>
In-Reply-To: <494908@nixpkgs.nixlore.dev>
References: <494908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494908/commits/bde318a7e00508ac71f409f7044a1ba4c7aeeb8c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pe/perl-language-server/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pe/perl-language-server/package.nix

diff --git a/pkgs/by-name/pe/perl-language-server/package.nix b/pkgs/by-name/pe/perl-language-server/package.nix
new file mode 100644
index 000000000000..f987649ad12b
--- /dev/null
+++ b/pkgs/by-name/pe/perl-language-server/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  makeBinaryWrapper,
+  perlPackages,
+  stdenvNoCC,
+}:
+
+let
+  inherit (perlPackages) perl PerlLanguageServer PerlTidy;
+in
+stdenvNoCC.mkDerivation {
+  pname = "perl-language-server";
+  inherit (PerlLanguageServer) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  # PerlTidy is suffixed so that a perltidy already on the PATH of the user wins
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${lib.getExe perl} "$out"/bin/perl-language-server \
+      --prefix PERL5LIB : ${perlPackages.makeFullPerlPath [ PerlLanguageServer ]} \
+      --suffix PATH : ${lib.makeBinPath [ PerlTidy ]} \
+      --add-flags "-MPerl::LanguageServer -e Perl::LanguageServer::run --"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Language Server for Perl";
+    homepage = "https://github.com/richterger/Perl-LanguageServer";
+    changelog = "https://github.com/richterger/Perl-LanguageServer/blob/V${PerlLanguageServer.version}/Changes.pod";
+    inherit (PerlLanguageServer.meta) license platforms;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "perl-language-server";
+  };
+}
