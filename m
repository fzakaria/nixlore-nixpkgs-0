From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Update forced renewal documentation
Date: Fri, 13 Nov 2026 21:46:02 +0000
Message-ID: <587855.patch.a27e2a83db03@nixpkgs.nixlore.dev>
In-Reply-To: <587855@nixpkgs.nixlore.dev>
References: <587855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587855/commits/a27e2a83db03f26167fd49f65d3b6b43ff3ed83f
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #587270

The instructions pointed to the wrong service name.
It's also required that the service is stopped first.
---
 nixos/doc/manual/redirects.json        |  3 --
 nixos/modules/security/acme/default.md | 45 ++++++++++----------------
 2 files changed, 17 insertions(+), 31 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index bd0de6396924..aa3e74b4c43c 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1939,9 +1939,6 @@
   "module-security-acme-regenerate": [
     "index.html#module-security-acme-regenerate"
   ],
-  "module-security-acme-fix-jws": [
-    "index.html#module-security-acme-fix-jws"
-  ],
   "module-security-acme-reload-dependencies": [
     "index.html#module-security-acme-reload-dependencies"
   ],
diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
index 25cc60c59372..3bf200f18723 100644
--- a/nixos/modules/security/acme/default.md
+++ b/nixos/modules/security/acme/default.md
@@ -347,36 +347,25 @@ can be applied to any service.
 }
 ```
 
-## Regenerating certificates {#module-security-acme-regenerate}
-
-Should you need to regenerate a particular certificate in a hurry, such
-as when a vulnerability is found in Let's Encrypt, there is now a convenient
-mechanism for doing so. Running
-`systemctl clean --what=state acme-example.com.service`
-will remove all certificate files and the account data for the given domain,
-allowing you to then `systemctl start acme-example.com.service`
-to generate fresh ones.
-
-## Fixing JWS Verification error {#module-security-acme-fix-jws}
-
-It is possible that your account credentials file may become corrupt and need
-to be regenerated. In this scenario lego will produce the error `JWS verification error`.
-The solution is to simply delete the associated accounts file and
-re-run the affected service(s).
-
-```shell
-# Find the accounts folder for the certificate
-systemctl cat acme-example.com.service | grep -Po 'accounts/[^:]*'
-export accountdir="$(!!)"
-# Move this folder to some place else
-mv /var/lib/acme/.lego/$accountdir{,.bak}
-# Recreate the folder using systemd-tmpfiles
-systemd-tmpfiles --create
-# Get a new account and reissue certificates
-# Note: Do this for all certs that share the same account email address
-systemctl start acme-example.com.service
+## Regenerating accounts and certificates {#module-security-acme-regenerate}
+
+Certificate and account state can be wiped on demand, which can remediate
+many types of renewal errors (e.g. JWS verification error) or be used
+to force immediate renewals.
+
+**Note**: This will remove account data for all certificate configurations
+using the same account settings, as it is shared amongst them.
+
+```sh
+# The service must be stopped to be cleaned.
+systemctl stop acme-order-renew-example.com.service
+systemctl clean --what=state acme-order-renew-example.com.service
+systemctl start acme-order-renew-example.com.service
 ```
 
+Upon start, the service will fetch fresh account data and certificates for
+the given domain.
+
 ## Ensuring dependencies for services that need to be reloaded when a certificate changes {#module-security-acme-reload-dependencies}
 
 Services that depend on ACME certificates and need to be reloaded can use one of two approaches to reload upon successful certificate acquisition or renewal:
