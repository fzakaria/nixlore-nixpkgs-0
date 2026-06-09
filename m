From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Tue, 09 Jun 2026 12:48:28 +0000
Message-ID: <529919.patch.ac10aa2f714a@nixpkgs.nixlore.dev>
In-Reply-To: <529919@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919/commits/ac10aa2f714abe3e11f93f2321e19be3aae70949
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/murmur.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 8f72e3c52b84..1c41396bbb91 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -278,6 +278,7 @@ in
             create any certificates and it doesn't add subdomains to
             existing ones – you will need to create them manually using
             {option}`security.acme.certs`.*
+            The server gracefully reloads after certificates are renewed.
           '';
         };
       };
@@ -360,6 +361,10 @@ in
           -o /run/murmur/murmurd.ini \
           -i ${configFile}
       '';
+      reload = ''
+        echo 'Reloading TLS settings specified in murmur.ini'
+        kill -USR1 $MAINPID
+      '';
 
       serviceConfig = {
         # murmurd doesn't fork when logging to the console.
