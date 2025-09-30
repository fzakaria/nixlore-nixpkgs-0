From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] krb5: mark broken on cygwin
Date: Tue, 30 Sep 2025 16:23:44 +0000
Message-ID: <447520.patch.bcb8f1253a2b@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/bcb8f1253a2be2a490734d92fd703860d693d648
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krb5/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 62b21154e65d..ae158da4bbf7 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -174,6 +174,9 @@ stdenv.mkDerivation rec {
     homepage = "http://web.mit.edu/kerberos/";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    # configure: error: Shared libraries are not yet supported on this platform.
+    # cygwin has a large patchset for this package
+    broken = stdenv.hostPlatform.isCygwin;
   };
 
   passthru = {
