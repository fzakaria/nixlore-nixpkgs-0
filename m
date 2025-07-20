From: "Uosis" <uosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm: set GRAALVM_HOME
Date: Sun, 20 Jul 2025 19:34:13 +0000
Message-ID: <426997.patch.ebb1bc42c778@nixpkgs.nixlore.dev>
In-Reply-To: <426997@nixpkgs.nixlore.dev>
References: <426997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426997/commits/ebb1bc42c778f83d8066492ae782ab54661c4a61
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/buildGraalvm.nix       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index df80f2fcc13e..003afab279f0 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -175,10 +175,11 @@ let
           rm -f $out/LICENSE_NATIVEIMAGE.txt
 
           # copy-paste openjdk's preFixup
-          # Set JAVA_HOME automatically.
+          # Set JAVA_HOME and GRAALVM_HOME automatically.
           mkdir -p $out/nix-support
           cat > $out/nix-support/setup-hook << EOF
           if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+          if [ -z "\''${GRAALVM_HOME-}" ]; then export GRAALVM_HOME=$out; fi
           EOF
 
           wrapProgram $out/bin/native-image \
