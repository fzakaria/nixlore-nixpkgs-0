From: =?utf-8?q?=E9=9F=B6=E5=85=89?= <87350612+shaogme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/62] kernel/modules-closure: copy modules.builtin.modinfo for depmod
Date: Fri, 30 Jan 2026 10:47:05 +0000
Message-ID: <485288.patch.7c7826241031@nixpkgs.nixlore.dev>
In-Reply-To: <485288@nixpkgs.nixlore.dev>
References: <485288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485288/commits/7c78262410310c0d9279e141ce41816b08774a6a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 pkgs/build-support/kernel/modules-closure.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 45423d21a570..f49c5ca49929 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -107,9 +107,11 @@ fi
 # copy module ordering hints for depmod
 cp $kernel/lib/modules/"$version"/modules.order $out/lib/modules/"$version"/.
 cp $kernel/lib/modules/"$version"/modules.builtin $out/lib/modules/"$version"/.
+cp $kernel/lib/modules/"$version"/modules.builtin.modinfo $out/lib/modules/"$version"/.
 
 depmod -b $out -a $version
 
 # remove original hints from final derivation
 rm $out/lib/modules/"$version"/modules.order
 rm $out/lib/modules/"$version"/modules.builtin
+rm $out/lib/modules/"$version"/modules.builtin.modinfo
