From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: adding assertion for use of googleAuthenticator
Date: Fri, 23 Jan 2026 11:35:38 +0000
Message-ID: <483040.patch.6520be1e3b43@nixpkgs.nixlore.dev>
In-Reply-To: <483040@nixpkgs.nixlore.dev>
References: <483040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483040/commits/6520be1e3b433aaa41097c554839211edef20998
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the use of googleAuthenticator with openssh
requires PasswordAuthentication to not be disabled. If it is
it will silently fail to write the relevant entries to the sshd
pam config.

This is supposed to provide clearer and faster feedback for this
particular setup.

https://github.com/NixOS/nixpkgs/issues/115044
---
 nixos/modules/security/pam.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 9f5ad83e0746..179f0d2700a8 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2279,6 +2279,16 @@ in
 
   config = {
     assertions = [
+      {
+        assertion =
+          (config.security.pam.services.sshd.googleAuthenticator.enable or false)
+          -> (config.services.openssh.settings.PasswordAuthentication != false);
+        message = ''
+          Using security.pam.services.sshd.googleAuthenticator requires
+          services.openssh.settings.PasswordAuthentication to not be disabled.
+          See https://github.com/NixOS/nixpkgs/issues/115044
+        '';
+      }
       {
         assertion = config.users.motd == "" || config.users.motdFile == null;
         message = ''
