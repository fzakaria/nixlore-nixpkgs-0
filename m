From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciinema_3: Install manpages and shell completions
Date: Wed, 27 Aug 2025 10:56:29 +0000
Message-ID: <437474.patch.7fa7a615f5f9@nixpkgs.nixlore.dev>
In-Reply-To: <437474@nixpkgs.nixlore.dev>
References: <437474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437474/commits/7fa7a615f5f9deb08c888b9d02638b6569a35152
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema_3/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
index 83ccc48a32e8..f72c6dc4c4d0 100644
--- a/pkgs/by-name/as/asciinema_3/package.nix
+++ b/pkgs/by-name/as/asciinema_3/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  installShellFiles,
   python3,
   rustPlatform,
   testers,
@@ -21,7 +22,18 @@ let
 
     cargoHash = "sha256-OsynIQeGjXHD1E9iDH4P7Jksr1APtGZkchzZB0DawIw=";
 
+    env.ASCIINEMA_GEN_DIR = "gendir";
+
     nativeCheckInputs = [ python3 ];
+    nativeBuildInputs = [ installShellFiles ];
+
+    postInstall = ''
+      installManPage gendir/man/*
+      installShellCompletion --cmd asciinema \
+        --bash gendir/completion/asciinema.bash \
+        --fish gendir/completion/asciinema.fish \
+        --zsh gendir/completion/_asciinema
+    '';
 
     checkFlags = [
       # ---- pty::tests::exec_quick stdout ----
