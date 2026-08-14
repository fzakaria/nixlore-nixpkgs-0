From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fetchsvnssh: take care of SVN_SSH on the nix side
Date: Fri, 14 Aug 2026 20:26:13 +0000
Message-ID: <552753.patch.774e326edec5@nixpkgs.nixlore.dev>
In-Reply-To: <552753@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753/commits/774e326edec5e8e581c2f42117e7eea5dfa2a8f1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsvnssh/builder.sh  | 4 ----
 pkgs/build-support/fetchsvnssh/default.nix | 6 ++++--
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchsvnssh/builder.sh b/pkgs/build-support/fetchsvnssh/builder.sh
index 622ac81a4602..b8ad652646ac 100644
--- a/pkgs/build-support/fetchsvnssh/builder.sh
+++ b/pkgs/build-support/fetchsvnssh/builder.sh
@@ -1,9 +1,5 @@
 echo "exporting $url (r$rev) into $out"
 
-if test "$sshSupport"; then
-    export SVN_SSH="$openssh/bin/ssh"
-fi
-
 # Pipe the "p" character into Subversion to force it to accept the
 # server's certificate.  This is perfectly safe: we don't care
 # whether the server is being spoofed --- only the cryptographic
diff --git a/pkgs/build-support/fetchsvnssh/default.nix b/pkgs/build-support/fetchsvnssh/default.nix
index baba9626bb21..1575de82bbb3 100644
--- a/pkgs/build-support/fetchsvnssh/default.nix
+++ b/pkgs/build-support/fetchsvnssh/default.nix
@@ -27,6 +27,10 @@ lib.fetchers.withNormalizedHash { } (
     strictDeps = true;
     __structuredAttrs = true;
 
+    env = lib.optionalAttrs sshSupport {
+      SVN_SSH = lib.getExe openssh;
+    };
+
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
@@ -37,8 +41,6 @@ lib.fetchers.withNormalizedHash { } (
       password
       url
       rev
-      sshSupport
-      openssh
       ;
   }
 )
