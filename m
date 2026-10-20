From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: use the system CA store by default
Date: Tue, 20 Oct 2026 21:44:45 +0000
Message-ID: <576560.patch.8e1cee272c81@nixpkgs.nixlore.dev>
In-Reply-To: <576560@nixpkgs.nixlore.dev>
References: <576560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576560/commits/8e1cee272c81ae66a1a6a46ef7733ef101a42e51
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pixi uses rustls with the bundled webpki root certificates by default.
That copy does not get cacert updates, for example the removal of
emSign ECC Root CA - G3 after the eMudhra intermediate revocations.

pixi has a PIXI_TLS_ROOT_CERTS setting. Set it to "system" with
--set-default, so that pixi uses the system store. Users can still
override it with the env var or the --tls-root-certs flag.

Ref: #576544

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/pi/pixi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index baa72d1c3e20..c4c7c361d63c 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   installShellFiles,
+  makeBinaryWrapper,
   libgit2,
   openssl,
   buildPackages,
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     installShellFiles
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -55,6 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
+  postFixup = ''
+    wrapProgram $out/bin/pixi --set-default PIXI_TLS_ROOT_CERTS system
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
