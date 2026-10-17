From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: include fix for CVE-2026-109786
Date: Sat, 17 Oct 2026 01:16:50 +0000
Message-ID: <575064.patch.d98536ff78ff@nixpkgs.nixlore.dev>
In-Reply-To: <575064@nixpkgs.nixlore.dev>
References: <575064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575064/commits/d98536ff78ff2ed9576652d9489f881df5b84c1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulnerability and fix confirmed by running the following command in the interactive tests:

```py
client.execute("sshpass -p wrongpasswd ssh -o StrictHostKeyChecking=no 'x 192.169.0.1 on@2001:db8:1::2'")
```

(cherry picked from commit cf5553c7c88574974f9c03b729f595f3daa41a28)
---
 pkgs/by-name/fa/fail2ban/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index 989edc8c7a3b..31c04541e366 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -67,6 +67,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       url = "https://github.com/fail2ban/fail2ban/commit/50ff131a0fd8f54fdeb14b48353f842ee8ae8c1a.patch";
       hash = "sha256-YGsUPfQRRDVqhBl7LogEfY0JqpLNkwPjihWIjfGdtnQ=";
     })
+    # remove next release
+    (fetchpatch {
+      name = "CVE-2026-109786.patch";
+      url = "https://github.com/fail2ban/fail2ban/commit/ddd879d22664904ace24e1255ac6571808c58187.patch";
+      hash = "sha256-0gsSgwlpsHAhF5LfV+tnGF/8ZgEWt5Sesk1eC7/iIcY=";
+    })
   ];
 
   preInstall = ''
