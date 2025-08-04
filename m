From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixosTests.sing-box: add resolved
Date: Mon, 04 Aug 2025 06:07:06 +0000
Message-ID: <430835.patch.9cc0e0ee20b8@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835/commits/9cc0e0ee20b899e47d3b2628619df62fe7d4f753
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sing-box.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index 26ac949f270d..0825684e0bed 100644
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
@@ -488,6 +494,12 @@ in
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
