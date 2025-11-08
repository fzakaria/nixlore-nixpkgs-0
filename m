From: "Phush" <rishaan.gupta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceshelf: update 0-unstable-2019-07-03 -> 0-unstable-2025-06-30
Date: Sat, 08 Nov 2025 11:50:47 +0000
Message-ID: <459723.patch.47c92bebcdd1@nixpkgs.nixlore.dev>
In-Reply-To: <459723@nixpkgs.nixlore.dev>
References: <459723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459723/commits/47c92bebcdd1f833370917028b35592898973294
X-GitHub-Login: nofishleft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 0-unstable-2019-07-03 is an old python 2 version, and doesn't work with python3.
- 0-unstable-2025-06-30 is the latest, and works with python3.
- add par2cmdline dependency, required for parity feature of iceshelf
- add boto3 dependency, required for iceshelf-retrieve
- export/expose iceshelf-retrieve & iceshelf-inspect executables
- use substitute instead of *inputs
---
 pkgs/by-name/ic/iceshelf/package.nix | 35 +++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
index de245fcf4b84..7c95e189a1fd 100644
--- a/pkgs/by-name/ic/iceshelf/package.nix
+++ b/pkgs/by-name/ic/iceshelf/package.nix
@@ -3,31 +3,54 @@
   fetchFromGitHub,
   git,
   awscli,
+  par2cmdline,
   python3,
+  sshpass,
+  openssh,
 }:
 
 python3.pkgs.buildPythonApplication {
   pname = "iceshelf";
-  version = "0-unstable-2019-07-03";
+  version = "0-unstable-2025-06-30";
 
   format = "other";
 
   src = fetchFromGitHub {
     owner = "mrworf";
     repo = "iceshelf";
-    rev = "26768dde3fc54fa412e523eb8f8552e866b4853b";
-    sha256 = "08rcbd14vn7312rmk2hyvdzvhibri31c4r5lzdrwb1n1y9q761qm";
+    rev = "5380c49e3f7f3df04b61a494b2d94db2f2c65e25";
+    sha256 = "09bbjlkb9kvsb5hrnm36gcgjw5rwchvyq4dza9jazsf6l5gmj8l6";
   };
 
+  postPatch = ''
+    substituteInPlace iceshelf --replace-fail "Popen(['git'" "Popen(['${git}/bin/git'"
+    substituteInPlace modules/fileutils.py --replace-fail "cmd = [\"par2\"" "cmd = ['${par2cmdline}/bin/par2'"
+    substituteInPlace modules/configuration.py --replace-fail "which(\"par2\")" "which('${par2cmdline}/bin/par2')"
+    substituteInPlace modules/providers/sftp.py \
+      --replace-fail "base += ['sshpass'" "base += ['${sshpass}/bin/sshpass'" \
+      --replace-fail "sftp_cmd = ['sftp'" "sftp_cmd = ['${openssh}/bin/sftp'" \
+      --replace-fail "_which('sshpass')" "_which('${sshpass}/bin/sshpass')" \
+      --replace-fail "_which('sftp')" "_which('${openssh}/bin/sftp')"
+    substituteInPlace modules/providers/scp.py \
+      --replace-fail "base += ['sshpass'" "base += ['${sshpass}/bin/sshpass'" \
+      --replace-fail "scp_cmd = ['scp'" "scp_cmd = ['${openssh}/bin/scp'" \
+      --replace-fail "_which('sshpass')" "_which('${sshpass}/bin/sshpass')" \
+      --replace-fail "_which('scp')" "_which('${openssh}/bin/scp')"
+    substituteInPlace modules/providers/s3.py \
+      --replace-fail "cmd = ['aws'" "cmd = ['${awscli}/bin/aws'" \
+      --replace-fail "_which('aws')" "_which('${awscli}/bin/aws')"
+    substituteInPlace modules/providers/glacier.py --replace-fail "_which('aws')" "_which('${awscli}/bin/aws')"
+    substituteInPlace modules/aws.py --replace-fail "cmd = ['aws'" "cmd = ['${awscli}/bin/aws'"
+  '';
+
   propagatedBuildInputs = [
-    git
-    awscli
     python3.pkgs.python-gnupg
+    python3.pkgs.boto3
   ];
 
   installPhase = ''
     mkdir -p $out/bin $out/share/doc/iceshelf $out/${python3.sitePackages}
-    cp -v iceshelf iceshelf-restore $out/bin
+    cp -v iceshelf iceshelf-restore iceshelf-retrieve iceshelf-inspect $out/bin
     cp -v iceshelf.sample.conf $out/share/doc/iceshelf/
     cp -rv modules $out/${python3.sitePackages}
   '';
