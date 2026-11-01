From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/forgejo: update mailer example configuration
Date: Sun, 01 Nov 2026 18:10:58 +0000
Message-ID: <581865.patch.eb56040292f1@nixpkgs.nixlore.dev>
In-Reply-To: <581865@nixpkgs.nixlore.dev>
References: <581865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581865/commits/eb56040292f104fe175215ea5edc496279be0776
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 61ecd1a061e5..4a4893e6a4bb 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -344,9 +344,10 @@ in
             };
             mailer = {
               ENABLED = true;
-              PROTOCOL = "sendmail";
-              FROM = "do-not-reply@example.org";
-              SENDMAIL_PATH = "''${pkgs.system-sendmail}/bin/sendmail";
+              PROTOCOL = "smtps";
+              SMTP_ADDR = "smtp.example.org";
+              FROM = "Forgejo Service <do-not-reply@example.org>";
+              USER = "do-not-reply@example.org";
             };
             other = {
               SHOW_FOOTER_VERSION = false;
