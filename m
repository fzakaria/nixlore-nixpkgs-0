From: "Luna Heyman" <luna.heyman@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m-cli: 0.3.0 -> 2.0.5
Date: Sun, 28 Sep 2025 14:58:14 +0000
Message-ID: <446927.patch.4d8328db9ae3@nixpkgs.nixlore.dev>
In-Reply-To: <446927@nixpkgs.nixlore.dev>
References: <446927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446927/commits/4d8328db9ae3b7efa08920145f8540996ab2ebcf
X-GitHub-Login: luna-the-tuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m-/m-cli/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/m-/m-cli/package.nix b/pkgs/by-name/m-/m-cli/package.nix
index 6d207a8606b6..340df4bf12e1 100644
--- a/pkgs/by-name/m-/m-cli/package.nix
+++ b/pkgs/by-name/m-/m-cli/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "m-cli";
-  version = "0.3.0";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "rgcr";
     repo = "m-cli";
     rev = "v${version}";
-    sha256 = "sha256-KzlE1DdVMLnGmcOS1a2HK4pASofD1EHpdqbzVVIxeb4=";
+    sha256 = "sha256-41o7RoRlHwAmzSREDhQpq2Lchkz8QPxJRqN42ShUJb8=";
   };
 
   dontBuild = true;
@@ -24,16 +24,17 @@ stdenv.mkDerivation rec {
       gsub(/^\[ -L.*|^\s+\|\| pushd.*|^popd.*/, "");
       gsub(/MPATH=.*/, "MPATH='$MPATH'");
       gsub(/(update|uninstall)_mcli \&\&.*/, "echo NOOP \\&\\& exit 0");
+      gsub(/get_version \&\&.*/, "echo m-cli version: ${version} \\&\\& exit 0");
       print
     }' m
 
-    install -Dt "$MPATH/plugins" -m755 plugins/*
+    install -Dt "$out/bin/plugins" -m755 plugins/*
 
     install -Dm755 m $out/bin/m
 
-    install -Dt "$out/share/bash-completion/completions/" -m444 completion/bash/m
-    install -Dt "$out/share/fish/vendor_completions.d/" -m444 completion/fish/m.fish
-    install -Dt "$out/share/zsh/site-functions/" -m444 completion/zsh/_m
+    install -Dt "$out/share/bash-completion/completions/" -m444 completions/bash/m
+    install -Dt "$out/share/fish/vendor_completions.d/" -m444 completions/fish/m.fish
+    install -Dt "$out/share/zsh/site-functions/" -m444 completions/zsh/_m
   '';
 
   meta = with lib; {
