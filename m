From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: fix build with Qt 6.12
Date: Mon, 26 Oct 2026 11:38:28 +0000
Message-ID: <579186.patch.1b9313791ea4@nixpkgs.nixlore.dev>
In-Reply-To: <579186@nixpkgs.nixlore.dev>
References: <579186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579186/commits/1b9313791ea4cb2839c649ac2b9419743f480d90
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QXmlStreamEntityResolver::resolveEntity became final in Qt 6.12, so
klayout's generated binding adaptor can no longer override it, which
fails the build: https://github.com/KLayout/klayout/issues/2515

Build with -without-qtbinding instead of patching: it skips building
the generated GSI reflection layer for Qt classes (src/gsiqt) that the
adaptor lives in, so the incompatibility never gets compiled. The
native Qt GUI is unaffected; only RBA::Qt/pya.Qt (building custom Qt
dialogs from Ruby/Python macros) is no longer available.

Assisted-by: Claude Code (Claude Sonnet 5, claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/kl/klayout/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
index d206ff9488da..6721ab365362 100644
--- a/pkgs/by-name/kl/klayout/package.nix
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -76,7 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
       -rpath $out/lib \
       -libpng \
       -libcurl \
-      -libexpat
+      -libexpat \
+      -without-qtbinding # avoids https://github.com/KLayout/klayout/issues/2515 (Qt 6.12)
 
     runHook postBuild
   '';
