From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Thu, 14 Aug 2025 03:18:44 +0000
Message-ID: <430835.c3186634996@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#issuecomment-3186634996
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are we sure the polkit/dbus rules work with dynamic user?

Not sure, the rules are for the new resolved service that doesn't seem to work, with sing-box complaining that a default interface is missing.

```diff
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -450,6 +450,12 @@ in
                   tag = "dns:fakeip";
                   inet4_range = "198.18.0.0/16";
                 }
+                {
+                  type = "resolved";
+                  tag = "dns:resolved";
+                  service = "service:resolved";
+                  accept_default_resolvers = true;
+                }
               ];
               rules = [
                 {
@@ -491,6 +497,12 @@ in
                 }
               ];
             };
+            services = [
+              {
+                type = "resolved";
+                tag = "service:resolved";
+              }
+            ];
           };
         };
       };
```
