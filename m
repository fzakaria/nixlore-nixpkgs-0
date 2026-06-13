From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fix kconfig choice determinism
Date: Sat, 13 Jun 2026 17:47:58 +0000
Message-ID: <531422.patch.333dc19eada2@nixpkgs.nixlore.dev>
In-Reply-To: <531422@nixpkgs.nixlore.dev>
References: <531422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531422/commits/333dc19eada2c087d18c9cb31d6f5368ec5123aa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looping over choices in a non-deterministic order and picking the first
matching choice is prone to nondeterminisim across builds.

This can e.g. cause kmod and kernel package to be built with different
PREEMPT options, which breaks vermagic and kmod loading.

Discovered together with these kind people:

Co-Authored-By: Will Fancher <elvishjerricco@gmail.com>
Co-Authored-By: K900 <me@0upti.me>
Co-Authored-By: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 pkgs/os-specific/linux/kernel/generate-config.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
index 57d3ab739cb6..990313d73613 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.pl
+++ b/pkgs/os-specific/linux/kernel/generate-config.pl
@@ -99,7 +99,7 @@ sub runConfig {
             # Is this a choice? ("choice[1-N]: ")
             elsif ($line =~ /choice\[(.*)\]: ###$/) {
                 my $answer = "";
-                foreach my $name (keys %choices) {
+                foreach my $name (sort (keys %choices)) {
                     $answer = $choices{$name} if ($answers{$name} || "") eq "y";
                 }
                 print STDERR "CHOICE: $1, ANSWER: $answer\n" if $debug;
