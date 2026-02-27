From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perlPackages.PerlLanguageServer: add missing EncodeLocale dependency
Date: Fri, 27 Feb 2026 19:01:30 +0000
Message-ID: <494908.patch.6bd72bf298a5@nixpkgs.nixlore.dev>
In-Reply-To: <494908@nixpkgs.nixlore.dev>
References: <494908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494908/commits/6bd72bf298a588b8dea442a81f729cc40b87146f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8986e0b13b67..745ee74630eb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -28383,12 +28383,24 @@ with self;
       CompilerLexer
       Coro
       DataDump
+      EncodeLocale
       HashSafeKeys
       IOAIO
       JSON
       Moose
       PadWalker
     ];
+    # Upstream tests load only Perl::LanguageServer, but the method roles and the debugger
+    # interface are loaded at runtime; the latter connects on load, so only compile it
+    postCheck = ''
+      perl -Iblib/lib -e '
+        use Perl::LanguageServer::Methods::DebugAdapter;
+        use Perl::LanguageServer::Methods::DebugAdapterInterface;
+        use Perl::LanguageServer::Methods::textDocument;
+        use Perl::LanguageServer::Methods::workspace;
+      '
+      perl -Iblib/lib -c blib/lib/Perl/LanguageServer/DebuggerInterface.pm
+    '';
     meta = {
       description = "Language Server and Debug Protocol Adapter for Perl";
       license = lib.licenses.artistic2;
