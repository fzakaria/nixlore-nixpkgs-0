From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/61] mobilizon: fix permissions on /var/lib/mobilizon and its folders
Date: Wed, 25 Feb 2026 15:28:42 +0000
Message-ID: <494069.patch.718474975bd1@nixpkgs.nixlore.dev>
In-Reply-To: <494069@nixpkgs.nixlore.dev>
References: <494069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494069/commits/718474975bd1cd3c831e2d5e8ec05d0724c03ad8
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Image uploads were broken due to /var/lib/mobilizon/uploads being root-owned.

The root cause is that systemd doesn't always process tmpfiles rules in the
listed order. The "Z" rule is actually applied first, so it didn't have any
effect on first run (when the directory doesn't exist). The other rules
would then proceed to create the directory structure, but any parent
directories that aren't explicitly listed would be root-owned.

The fix is to explicitly list parent directories with the proper owner.
---
 nixos/modules/services/web-apps/mobilizon.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index 35efbeb767d6..77a19e60a074 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -398,7 +398,10 @@ in
     };
 
     systemd.tmpfiles.rules = [
+      "d /var/lib/mobilizon 700 mobilizon mobilizon - -"
       "d /var/lib/mobilizon/sitemap 700 mobilizon mobilizon - -"
+      "d /var/lib/mobilizon/uploads 700 mobilizon mobilizon - -"
+      "d /var/lib/mobilizon/uploads/exports 700 mobilizon mobilizon - -"
       "d /var/lib/mobilizon/uploads/exports/csv 700 mobilizon mobilizon - -"
       "Z /var/lib/mobilizon 700 mobilizon mobilizon - -"
     ];
