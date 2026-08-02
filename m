From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] findutils: enable structuredAttrs
Date: Sun, 02 Aug 2026 21:16:17 +0000
Message-ID: <548570.patch.48a056c33cfe@nixpkgs.nixlore.dev>
In-Reply-To: <548570@nixpkgs.nixlore.dev>
References: <548570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548570/commits/48a056c33cfeb3f5cc174e544d56adc75f253f04
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/findutils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 366d5f3431d3..b52fb1c5bd1d 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
   # or you can check libc/include/sys/cdefs.h in bionic source code
   hardeningDisable = lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/findutils/";
     changelog = "https://cgit.git.savannah.gnu.org/cgit/findutils.git/tree/NEWS?h=v${finalAttrs.version}";
