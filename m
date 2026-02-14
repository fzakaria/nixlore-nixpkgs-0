From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: add shell completion
Date: Sat, 14 Feb 2026 06:44:39 +0000
Message-ID: <490312.patch.aa74d021e099@nixpkgs.nixlore.dev>
In-Reply-To: <490312@nixpkgs.nixlore.dev>
References: <490312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490312/commits/aa74d021e099e8ff108b4cb24b9490d0f2238664
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guanran Wang <guanran928@outlook.com>
---
 pkgs/tools/security/pass/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index f38a0445daf9..8698feb1bc7a 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -19,6 +19,7 @@
   procps,
   qrencode,
   makeWrapper,
+  installShellFiles,
   pass,
 
   xclip ? null,
@@ -95,7 +96,10 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin ./no-darwin-getopt.patch;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   buildInputs = [ bash ];
 
@@ -104,7 +108,13 @@ stdenv.mkDerivation rec {
     "WITH_ALLCOMP=yes"
   ];
 
-  postInstall = lib.optionalString dmenuSupport ''
+  postInstall = ''
+    installShellCompletion --cmd pass \
+      --bash ./src/completion/pass.bash-completion \
+      --fish ./src/completion/pass.fish-completion \
+      --zsh  ./src/completion/pass.zsh-completion
+  ''
+  + lib.optionalString dmenuSupport ''
     cp "contrib/dmenu/passmenu" "$out/bin/"
   '';
 
