From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix userborn-immutable-etc test
Date: Tue, 16 Sep 2025 12:06:24 +0000
Message-ID: <443409.patch.84f6bb745426@nixpkgs.nixlore.dev>
In-Reply-To: <443409@nixpkgs.nixlore.dev>
References: <443409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443409/commits/84f6bb74542606adcfa7c300e2148012657d709c
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/resolvconf.conf tries to modify files in /etc which obviously
doesn't work with an immutable /etc. Use systemd-networkd instead which
doesn't touch files in /etc.
---
 nixos/tests/userborn-immutable-etc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/userborn-immutable-etc.nix b/nixos/tests/userborn-immutable-etc.nix
index e95fba23063b..b4b1b56fc2fd 100644
--- a/nixos/tests/userborn-immutable-etc.nix
+++ b/nixos/tests/userborn-immutable-etc.nix
@@ -6,6 +6,7 @@ let
   common = {
     services.userborn.enable = true;
     boot.initrd.systemd.enable = true;
+    networking.useNetworkd = true;
     system.etc.overlay = {
       enable = true;
       mutable = false;
