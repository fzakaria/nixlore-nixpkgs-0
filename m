From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: include fix for CVE-2026-109786
Date: Fri, 16 Oct 2026 09:17:38 +0000
Message-ID: <574773.patch.cf5553c7c885@nixpkgs.nixlore.dev>
In-Reply-To: <574773@nixpkgs.nixlore.dev>
References: <574773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574773/commits/cf5553c7c88574974f9c03b729f595f3daa41a28
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulnerability and fix confirmed by running the following command in the interactive tests:

```py
client.execute("sshpass -p wrongpasswd ssh -o StrictHostKeyChecking=no 'x 192.169.0.1 on@2001:db8:1::2'")
```
---
 pkgs/by-name/fa/fail2ban/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index a39b9a5662bc..5ce5842e6f49 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -65,6 +65,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       # causes merge conflicts
       excludes = [ "ChangeLog" ];
     })
+    # remove next release
+    (fetchpatch {
+      name = "CVE-2026-109786.patch";
+      url = "https://github.com/fail2ban/fail2ban/commit/ddd879d22664904ace24e1255ac6571808c58187.patch";
+      hash = "sha256-0gsSgwlpsHAhF5LfV+tnGF/8ZgEWt5Sesk1eC7/iIcY=";
+    })
   ];
 
   preInstall = ''
