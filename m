From: "jmholla" <jmholla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: remove subuid/subgid ranges to fix UID allocation errors
Date: Wed, 17 Sep 2025 21:50:07 +0000
Message-ID: <437903.c3304665154@nixpkgs.nixlore.dev>
In-Reply-To: <437903@nixpkgs.nixlore.dev>
References: <437903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437903#issuecomment-3304665154
X-GitHub-Login: jmholla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running a system with my proposed range changes for the past few weeks, and it's at 128 provisioned users so far. I'd be happy to update this PR or make a new one with those changes, but I don't want to step on toes if neither of these options are not the right way to go about things.

My patch:
```
diff --git i/nixos/modules/config/update-users-groups.pl w/nixos/modules/config/update-users-groups.pl
index 0d192ae04073..a9d26944ce6c 100644
--- i/nixos/modules/config/update-users-groups.pl
+++ w/nixos/modules/config/update-users-groups.pl
@@ -334,8 +334,11 @@ sub parseUser {
 sub allocSubUid {
     my ($name, @rest) = @_;
 
-    # TODO: No upper bounds?
-    my ($min, $max, $delta) = (100000, 100000 + 100 * 65536, 65536);
+    # The upper bound of 29000 users comes is derived from limits in
+    # nixos/modules/programs/shadow.nix which allocates the UID ranges
+    # 1000-29999 for regular users. System users are not allocated
+    # subordinate user or group IDs.
+    my ($min, $max, $delta) = (100000, 100000 + 29000 * 65536 - 1, 65536);
     my $prevId = $subUidMap->{$name};
     if (defined $prevId && !defined $subUidsUsed{$prevId}) {
         $subUidsUsed{$prevId} = 1;
```
