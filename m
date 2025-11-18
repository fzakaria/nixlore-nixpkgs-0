From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cowsay: cowthink fix #462638
Date: Tue, 18 Nov 2025 17:33:33 +0000
Message-ID: <462949.patch.cac36c26545f@nixpkgs.nixlore.dev>
In-Reply-To: <462949@nixpkgs.nixlore.dev>
References: <462949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462949/commits/cac36c26545f4fecb21175c0d0f180bd5cb795db
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cowsay/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/co/cowsay/package.nix b/pkgs/by-name/co/cowsay/package.nix
index aad6eefb68e8..be3db6982fe5 100644
--- a/pkgs/by-name/co/cowsay/package.nix
+++ b/pkgs/by-name/co/cowsay/package.nix
@@ -33,6 +33,17 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/cowsay \
       --suffix COWPATH : $out/share/cowsay/cows
+
+    # Replace the cowthink symlink with a Perl wrapper that sets $0 correctly
+    # This is necessary because exec -a doesn't work for Perl scripts
+    rm $out/bin/cowthink
+    cat > $out/bin/cowthink << EOF
+    #!/usr/bin/env perl
+    \$0 = "cowthink";
+    \$ENV{COWPATH} = "\$ENV{COWPATH}" . (\$ENV{COWPATH} ? ":" : "") . "$out/share/cowsay/cows";
+    do "$out/bin/.cowsay-wrapped";
+    EOF
+    chmod +x $out/bin/cowthink
   '';
 
   passthru = {
