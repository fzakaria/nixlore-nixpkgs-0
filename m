From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zammad: set recommended nginx headers
Date: Fri, 13 Nov 2026 12:07:49 +0000
Message-ID: <587639.patch.a3b029e9cc36@nixpkgs.nixlore.dev>
In-Reply-To: <587639@nixpkgs.nixlore.dev>
References: <587639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587639/commits/a3b029e9cc36e23666ae32e7cd1c88c74b1b9f2a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recommended in https://zammad.com/en/product/releases/7-2-3
---
 nixos/modules/services/development/zammad.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 0f334975df12..f60a8e988534 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -284,6 +284,9 @@ in
               extraConfig = # nginx
                 ''
                   proxy_set_header CLIENT_IP $remote_addr;
+                  # Recommended in https://zammad.com/en/product/releases/7-2-3
+                  proxy_set_header X-Forwarded-User "";
+                  proxy_set_header Remote-User "";
                 '';
             };
             "/cable" = {
@@ -292,6 +295,9 @@ in
               extraConfig = # nginx
                 ''
                   proxy_set_header CLIENT_IP $remote_addr;
+                  # Recommended in https://zammad.com/en/product/releases/7-2-3
+                  proxy_set_header X-Forwarded-User "";
+                  proxy_set_header Remote-User "";
                 '';
             };
             "/ws" = {
@@ -300,6 +306,9 @@ in
               extraConfig = # nginx
                 ''
                   proxy_set_header CLIENT_IP $remote_addr;
+                  # Recommended in https://zammad.com/en/product/releases/7-2-3
+                  proxy_set_header X-Forwarded-User "";
+                  proxy_set_header Remote-User "";
                 '';
             };
           };
