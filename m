From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] curl-impersonate: add c-ares support
Date: Fri, 24 Jul 2026 22:53:37 +0000
Message-ID: <545422.patch.64101129c982@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/64101129c982dc3391dd9690b651c4f59d85e1bb
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl-impersonate/package.nix     | 9 +++++++++
 pkgs/by-name/cu/curl-impersonateFull/package.nix | 9 +++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/cu/curl-impersonateFull/package.nix

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index fc69e9222bd6..bc97666dd282 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -7,6 +7,7 @@
   buildGoModule,
   installShellFiles,
   buildPackages,
+  c-ares,
   zlib,
   zstd,
   sqlite,
@@ -24,6 +25,7 @@
   go,
   p11-kit,
   nixosTests,
+  c-aresSupport ? false,
 }:
 stdenv.mkDerivation rec {
   pname = "curl-impersonate";
@@ -127,6 +129,13 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace Makefile.in \
       --replace-fail "-lc++" "-lstdc++"
+
+    ${lib.optionalString c-aresSupport ''
+      substituteInPlace Makefile.in \
+        --replace-fail \
+          'config_flags="$$config_flags --enable-ipv6";' \
+          'config_flags="$$config_flags --enable-ipv6"; config_flags="$$config_flags --enable-ares=${lib.getDev c-ares}";'
+    ''}
   '';
 
   preConfigure = ''
diff --git a/pkgs/by-name/cu/curl-impersonateFull/package.nix b/pkgs/by-name/cu/curl-impersonateFull/package.nix
new file mode 100644
index 000000000000..57c943a5635d
--- /dev/null
+++ b/pkgs/by-name/cu/curl-impersonateFull/package.nix
@@ -0,0 +1,9 @@
+{ lib, curl-impersonate }:
+
+# nixpkgs-update: no auto update
+curl-impersonate.override {
+  c-aresSupport = true;
+}
+// {
+  meta = lib.removeAttrs (curl-impersonate.meta or { }) [ "position" ];
+}
