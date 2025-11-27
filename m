From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab/patches/remove-hardcoded-locations-patch: change actionmailer arguments to array
Date: Thu, 27 Nov 2025 15:49:26 +0000
Message-ID: <465655.patch.c05c4ad3ecfd@nixpkgs.nixlore.dev>
In-Reply-To: <465655@nixpkgs.nixlore.dev>
References: <465655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465655/commits/c05c4ad3ecfd21376bf7f0de44432447356ba306
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since rails/actionmailer v7.2 the interface of passing options to sendmail via args string is removed [0], one now must use the param option which passes an array containig the options for sendmail

[0]: https://github.com/rails/rails/blob/7-2-stable/actionmailer/CHANGELOG.md
---
 nixos/modules/services/misc/gitlab.nix                  | 2 +-
 pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index f0c21379ee3c..811a53604a53 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -511,7 +511,7 @@ in
             ActionMailer::Base.delivery_method = :sendmail
             ActionMailer::Base.sendmail_settings = {
               location: "/run/wrappers/bin/sendmail",
-              arguments: "-i -t"
+              arguments: ['-i', '-t']
             }
           end
         '';
diff --git a/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch b/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch
index 1a468724e354..653cefcb5a8c 100644
--- a/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch
+++ b/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch
@@ -12,7 +12,7 @@ index e1a7db8d860..5823f170410 100644
 -  # # }
 +  config.action_mailer.sendmail_settings = {
 +    location: '/run/wrappers/bin/sendmail',
-+    arguments: '-i -t'
++    arguments: ['-i', '-t']
 +  }
    config.action_mailer.perform_deliveries = true
    config.action_mailer.raise_delivery_errors = true
