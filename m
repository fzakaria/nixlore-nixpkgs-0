From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auditd: adjust defaults according to upstream
Date: Thu, 06 Aug 2026 15:40:02 +0000
Message-ID: <549914.patch.9664cdb37ea1@nixpkgs.nixlore.dev>
In-Reply-To: <549914@nixpkgs.nixlore.dev>
References: <549914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549914/commits/9664cdb37ea10839d018f0b3d3da5587ba55c8e7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `man 8 audisp-af_unix`:

> If the output format is not specified, the plugin defaults to the "string" format.

`string` format is more compatible with existing parsers,
and differing from the upstream default should be opt-in.

Also adjust the socket path in the option description to what we actually set up.
---
 nixos/modules/security/auditd.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index e79b0a2c9231..d971b5db2e86 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -151,10 +151,9 @@ in
             path = lib.getExe' config.security.auditd.package "audisp-af_unix";
             args = [
               "0640"
-              "/var/run/audispd_events"
+              "/run/audit/audispd_events"
               "string"
             ];
-            format = "binary";
           };
           remote = {
             path = lib.getExe' config.security.auditd.package "audisp-remote";
@@ -234,7 +233,6 @@ in
           "/run/audit/audispd_events"
           "string"
         ];
-        format = "binary";
       };
       remote = {
         path = lib.getExe' cfg.package "audisp-remote";
