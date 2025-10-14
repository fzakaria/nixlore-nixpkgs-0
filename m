From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] buildEnv: support paths with spaces in them
Date: Tue, 14 Oct 2025 04:44:57 +0000
Message-ID: <451864.patch.1771cac9343f@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/1771cac9343fcf35872c5cb4b9a8275fd32d74ed
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin frequently has paths that have spaces in them such  as
"/Library/Application Support"
this makes spaces able to be supported in the pathsToLink
---
 pkgs/build-support/buildenv/builder.pl | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index f2fdf36f79e5..beb4c8d25e06 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -15,7 +15,8 @@ $SIG{__DIE__}  = sub { die "pkgs.buildEnv error: ", @_ };
 my $out = $ENV{"out"};
 my $extraPrefix = $ENV{"extraPrefix"};
 
-my @pathsToLink = split ' ', $ENV{"pathsToLink"};
+my @pathsToLink = split /(?<!\\) /, $ENV{"pathsToLink"};
+@pathsToLink = map { s/\\ / /g; $_ } @pathsToLink;
 
 sub isInPathsToLink($path) {
     $path = "/" if $path eq "";
