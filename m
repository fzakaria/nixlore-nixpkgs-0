From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: relax constraints about readdir contents
Date: Mon, 24 Nov 2025 14:07:21 +0000
Message-ID: <464591.patch.f3283d12a9e8@nixpkgs.nixlore.dev>
In-Reply-To: <464591@nixpkgs.nixlore.dev>
References: <464591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464591/commits/f3283d12a9e831cd586718853e37af71a8da014b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 866aaf8e61dec3665f29e339f93353dcb20e08d4)
---
 pkgs/build-support/buildenv/builder.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index f66acf3d5e75..cf4fc875b585 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -74,7 +74,7 @@ sub findFiles;
 
 sub findFilesInDir($relName, $target, $ignoreCollisions, $checkCollisionContents, $priority, $ignoreSingleFileOutputs) {
     opendir DIR, "$target" or die "cannot open `$target': $!";
-    my @names = readdir DIR or die;
+    my @names = readdir DIR;
     closedir DIR;
 
     foreach my $name (@names) {
