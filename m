From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/systemd-lib: preserve string context for path values in toOption
Date: Wed, 15 Jul 2026 07:45:36 +0000
Message-ID: <542140.patch.38a9e3483bb8@nixpkgs.nixlore.dev>
In-Reply-To: <542140@nixpkgs.nixlore.dev>
References: <542140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542140/commits/38a9e3483bb8a76f6f64e9861515ffa4319b16c7
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 99cc42c48a1d..b2987161f34d 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -347,6 +347,9 @@ rec {
       "true"
     else if x == false then
       "false"
+    else if builtins.isPath x then
+      # preserve string context; toString on a path drops it
+      "${x}"
     else
       toString x;
 
