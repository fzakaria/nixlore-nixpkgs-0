From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/paperless: download more RAM
Date: Wed, 29 Jul 2026 09:59:26 +0000
Message-ID: <547039.patch.3e412102a182@nixpkgs.nixlore.dev>
In-Reply-To: <547039@nixpkgs.nixlore.dev>
References: <547039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547039/commits/3e412102a182f34205f41f9238d583a82f52aac9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to OOM fairly consistently on aarch64, and every other time or so on x86_64.
---
 nixos/tests/paperless.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index 3f215febda7c..fe260b7e5f80 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -35,6 +35,9 @@
                 };
               };
             };
+
+            # OOMs randomly otherwise. ✨️AI✨️ or something idk.
+            virtualisation.memorySize = 2048;
           };
         postgres = {
           imports = [ self.simple ];
