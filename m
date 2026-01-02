From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello: fix cygwin build
Date: Fri, 02 Jan 2026 18:21:33 +0000
Message-ID: <476321.patch.39947544c7d6@nixpkgs.nixlore.dev>
In-Reply-To: <476321@nixpkgs.nixlore.dev>
References: <476321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476321/commits/39947544c7d61330800484892fd6f5e609826ec6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index bbcce772a3aa..a789c0a75583 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-liconv";
   };
 
+  # lib/string.h:754:20: error: expected declaration specifiers or '...' before numeric constant
+  # The embedded gnulib is currently broken on cygwin when fortify is enabled.
+  # This can be removed when gnulib is updated with the fix:
+  # https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commitdiff_plain;h=c44fe03b72687c9e913727724c29bdb49c1f86e3
+  hardeningDisable = lib.optional stdenv.hostPlatform.isCygwin "fortify";
+
   doCheck = true;
 
   doInstallCheck = true;
