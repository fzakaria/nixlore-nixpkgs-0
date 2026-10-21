From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: update makestep.limit type
Date: Wed, 21 Oct 2026 06:29:40 +0000
Message-ID: <576704.patch.2b929facd978@nixpkgs.nixlore.dev>
In-Reply-To: <576704@nixpkgs.nixlore.dev>
References: <576704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576704/commits/2b929facd978c1d67829056e81626958e92bd562
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presently, the makestep.limit must be >= 0.

The [documentation](https://chrony-project.org/doc/4.9/chrony.conf.html#makestep)
notes that "a negative value disables the limit", but the type prevents a negative
value being set.

Thus the type has been updated from `lib.types.ints.positive` to `lib.types.int`.

This will allow for the example given in the
[FAQ](https://chrony-project.org/faq.html#_is_code_chronyd_code_allowed_to_step_the_system_clock)
of `makestep 1 -1` to be implemented by downstream users.
---
 nixos/modules/services/networking/ntp/chrony.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 628fb09ed156..d8d49552aa51 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -196,10 +196,11 @@ in
         };
 
         limit = lib.mkOption {
-          type = lib.types.ints.positive;
+          type = lib.types.int;
           default = 3;
           description = ''
             The maximum number of times the system clock will be stepped.
+            A negative value disables the limit.
           '';
         };
       };
