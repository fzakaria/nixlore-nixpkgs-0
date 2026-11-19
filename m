From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortenPerlShebang: deprecate
Date: Thu, 19 Nov 2026 18:41:25 +0000
Message-ID: <590552.patch.09cab4fa321c@nixpkgs.nixlore.dev>
In-Reply-To: <590552@nixpkgs.nixlore.dev>
References: <590552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590552/commits/09cab4fa321c2b6f950fa16e27064ed6f8ea3adb
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sh/shortenPerlShebang/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shortenPerlShebang/package.nix b/pkgs/by-name/sh/shortenPerlShebang/package.nix
index 7b8037a44709..4fdbdf5d1745 100644
--- a/pkgs/by-name/sh/shortenPerlShebang/package.nix
+++ b/pkgs/by-name/sh/shortenPerlShebang/package.nix
@@ -7,5 +7,8 @@
 makeSetupHook {
   name = "shorten-perl-shebang-hook";
   propagatedBuildInputs = [ dieHook ];
-  meta.license = lib.licenses.mit;
+  meta = {
+    license = lib.licenses.mit;
+    problems.deprecated.message = "shortenPerlShebang is a no-op; remove it from nativeBuildInputs and drop any calls to the shortenPerlShebang function.";
+  };
 } ./shorten-perl-shebang.sh
