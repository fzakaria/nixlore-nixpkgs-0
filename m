From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] audit: install bash completion
Date: Tue, 29 Jul 2025 19:03:11 +0000
Message-ID: <429438.patch.e95522945e94@nixpkgs.nixlore.dev>
In-Reply-To: <429438@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438/commits/e95522945e94f8f3a05f14285ecbc6cef08c7cfc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 1181fcd8514a..ad32857876fd 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -10,6 +10,7 @@
   swig,
   pkgsCross,
   libcap_ng,
+  installShellFiles,
 
   # Enabling python support while cross compiling would be possible, but the
   # configure script tries executing python to gather info instead of relying on
@@ -61,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
+    installShellFiles
   ]
   ++ lib.optionals enablePython [
     python3
@@ -85,6 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
     (if enablePython then "--with-python" else "--without-python")
   ];
 
+  postInstall = ''
+    installShellCompletion --bash init.d/audit.bash_completion
+  '';
+
   enableParallelBuilding = true;
 
   passthru = {
