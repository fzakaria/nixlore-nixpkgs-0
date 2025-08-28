From: "Gasper Vozel" <gv@niteo.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: remove subuid/subgid ranges to fix UID allocation errors
Date: Thu, 28 Aug 2025 12:44:03 +0000
Message-ID: <437903.patch.3efe8e5a1db9@nixpkgs.nixlore.dev>
In-Reply-To: <437903@nixpkgs.nixlore.dev>
References: <437903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437903/commits/3efe8e5a1db92105353313efe6ee7d3f541e6665
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves "update-users-groups.pl: out of free UIDs or GIDs" error
by increasing the hardcoded UID ranges by 100x.

Refs: https://github.com/NixOS/nixpkgs/issues/437870
---
 nixos/modules/config/update-users-groups.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 0d192ae04073..baa8fff2cdaf 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -334,8 +334,8 @@ $subUidsPrevUsed{$_} = 1 foreach values %{$subUidMap};
 sub allocSubUid {
     my ($name, @rest) = @_;
 
-    # TODO: No upper bounds?
-    my ($min, $max, $delta) = (100000, 100000 + 100 * 65536, 65536);
+    # uid_t/gid_t are 32-bit unsigned on Linux => theoretical range 0 ... 4,294,967,295.
+    my ($min, $max, $delta) = (100000, 100000 + 10000 * 65536, 65536);
     my $prevId = $subUidMap->{$name};
     if (defined $prevId && !defined $subUidsUsed{$prevId}) {
         $subUidsUsed{$prevId} = 1;
