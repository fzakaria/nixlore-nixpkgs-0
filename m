From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] maintainer-list: Fix M0ustach3 maintainer entry
Date: Sun, 01 Feb 2026 20:33:23 +0000
Message-ID: <486021.patch.647e08cfb442@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/647e08cfb4427d738b0fa54aab2299cce14ce6c7
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two different PRs, two different issues.

The first PR, chronologically-merged-in, #426687 introduced a new
module, and while reviewers “reviewed” the `meta.maintainers` entry,
they did not notice the maintainer was not in the maintainers list file.

 - https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311053832

Then, in #437310, merged a few days later, another new module was added
with M0ustach3 as a maintainer. At the very least, an attempt was made
in de66c73a1938d53625e552ab8e1cdfa62ae4fb1f to add the maintainer to the
list, but an unfortunate typo (or two?) in the maintainers list entry
means the two intended usage of the new entry still don't work.

The issue here is not from the contributors. The reviewers and
committers could have done better, but it's not even truly their fault.
The issue is the meta information in NixOS modules was never checked. In
any way AFAICT. Otherwise this would have been caught immediately, and
not four months later.

Anyway, the intent clearly is that the entry should matche the GitHub
username.

(cherry picked from commit 43eca5c08d72437a4caf90fdc89dc509f6621981)
---
 maintainers/maintainer-list.nix              | 2 +-
 nixos/modules/services/misc/memos.nix        | 2 +-
 nixos/modules/services/security/crowdsec.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e4a83afdc213..736a5d659b1b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15683,7 +15683,7 @@
     github = "M0streng0";
     githubId = 85799811;
   };
-  m0ustache3 = {
+  M0ustach3 = {
     name = "M0ustach3";
     github = "M0ustach3";
     githubId = 37956764;
diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
index 5847e90c9c06..5e74931c579f 100644
--- a/nixos/modules/services/misc/memos.nix
+++ b/nixos/modules/services/misc/memos.nix
@@ -195,5 +195,5 @@ in
     };
   };
 
-  meta.maintainers = [ lib.maintainers.m0ustach3 ];
+  meta.maintainers = [ lib.maintainers.M0ustach3 ];
 }
diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 9a1e255441c7..5fe3b495bc50 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -984,7 +984,7 @@ in
 
   meta = {
     maintainers = with lib.maintainers; [
-      m0ustach3
+      M0ustach3
       tornax
       jk
     ];
