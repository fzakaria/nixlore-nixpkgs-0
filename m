From: "Nathan Warner" <nathan@frcv.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Fixed formatting
Date: Wed, 16 Jul 2025 21:16:26 +0000
Message-ID: <425919.patch.106191f66283@nixpkgs.nixlore.dev>
In-Reply-To: <425919@nixpkgs.nixlore.dev>
References: <425919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425919/commits/106191f662830b1d208d60808f32c2da84a8ee5e
X-GitHub-Login: itsamenathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asdf-vm/package.nix | 46 +++++++++++++++--------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
index d2e64fac46b8..552bd09efd9c 100644
--- a/pkgs/by-name/as/asdf-vm/package.nix
+++ b/pkgs/by-name/as/asdf-vm/package.nix
@@ -28,28 +28,30 @@ buildGoModule rec {
   # Tests have additional requirements
   doCheck = false;
 
-  postInstall = ''
-        # Install profile.d script for environment setup
-        mkdir -p $out/etc/profile.d
-        cat > $out/etc/profile.d/asdf-prepare.sh <<'EOF'
-    export ASDF_DIR="$out"
-    export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
-    EOF
-
-        # Wrap the asdf binary to set ASDF_DIR
-        wrapProgram $out/bin/asdf \
-          --set ASDF_DIR $out
-
-        # Generate and install shell completions
-        mkdir -p $out/share/completions
-
-        # Generate completions using the built asdf binary
-'' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-        installShellCompletion --cmd asdf \
-          --bash <($out/bin/asdf completion bash) \
-          --fish <($out/bin/asdf completion fish) \
-          --zsh <($out/bin/asdf completion zsh)
-  '';
+  postInstall =
+    ''
+      # Install profile.d script for environment setup
+      mkdir -p $out/etc/profile.d
+      cat > $out/etc/profile.d/asdf-prepare.sh <<'EOF'
+      export ASDF_DIR="$out"
+      export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
+      EOF
+
+      # Wrap the asdf binary to set ASDF_DIR
+      wrapProgram $out/bin/asdf \
+        --set ASDF_DIR $out
+
+      # Generate and install shell completions
+      mkdir -p $out/share/completions
+
+      # Generate completions using the built asdf binary
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd asdf \
+        --bash <($out/bin/asdf completion bash) \
+        --fish <($out/bin/asdf completion fish) \
+        --zsh <($out/bin/asdf completion zsh)
+    '';
 
   meta = with lib; {
     description = "Extendable version manager with support for Ruby, Node.js, Erlang & more";
