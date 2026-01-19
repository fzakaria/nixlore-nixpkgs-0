From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws_mturk_clt: remove
Date: Mon, 19 Jan 2026 00:14:59 +0000
Message-ID: <481477.patch.16a221a986c1@nixpkgs.nixlore.dev>
In-Reply-To: <481477@nixpkgs.nixlore.dev>
References: <481477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481477/commits/16a221a986c18058290a4a64a7fb7afaf82cd2ac
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfree package unmaintained since 2012.
Users should use `awscli` with `mturk` subcommands instead.
---
 pkgs/by-name/aw/aws_mturk_clt/package.nix | 52 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/aw/aws_mturk_clt/package.nix

diff --git a/pkgs/by-name/aw/aws_mturk_clt/package.nix b/pkgs/by-name/aw/aws_mturk_clt/package.nix
deleted file mode 100644
index 4d6408a0e69d..000000000000
--- a/pkgs/by-name/aw/aws_mturk_clt/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jre,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "aws-mturk-clt";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://mturk.s3.amazonaws.com/CLTSource/aws-mturk-clt-${version}.tar.gz";
-    sha256 = "00yyc7k3iygg83cknv9i2dsaxwpwzdkc8a2l9j56lg999hw3mqm3";
-  };
-
-  installPhase = ''
-    mkdir -p $out
-    cp -prvd bin $out/
-
-    for i in $out/bin/*.sh; do
-      sed -i "$i" -e "s|^MTURK_CMD_HOME=.*|MTURK_CMD_HOME=$out\nexport JAVA_HOME=${jre}|"
-    done
-
-    mkdir -p $out/lib
-    cp -prvd lib/* $out/lib/
-  ''; # */
-
-  meta = {
-    homepage = "https://requester.mturk.com/developer";
-    description = "Command line tools for interacting with the Amazon Mechanical Turk";
-    license = lib.licenses.amazonsl;
-
-    longDescription = ''
-      The Amazon Mechanical Turk is a crowdsourcing marketplace that
-      allows users (“requesters”) to submit tasks to be performed by
-      other humans (“workers”) for a small fee.  This package
-      contains command-line tools for submitting tasks, querying
-      results, and so on.
-
-      The command-line tools expect a file
-      <filename>mturk.properties<filename> in the current directory,
-      which should contain the following:
-
-      <screen>
-      access_key=[insert your access key here]
-      secret_key=[insert your secret key here]
-      service_url=http://mechanicalturk.amazonaws.com/?Service=AWSMechanicalTurkRequester
-      </screen>
-    '';
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d279f6c5672c..f8594d99a41a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -337,6 +337,7 @@ mapAliases {
   avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
   awesome-4-0 = throw "'awesome-4-0' has been renamed to/replaced by 'awesome'"; # Converted to throw 2025-10-27
   awf = throw "'awf' has been removed as the upstream project was archived in 2021"; # Added 2025-10-03
+  aws_mturk_clt = throw "'aws_mturk_clt' has been removed due to being unmaintained upstream. Use 'awscli' with 'mturk' subcommands instead."; # Added 2026-01-19
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
