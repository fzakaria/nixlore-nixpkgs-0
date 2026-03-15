From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/actkbd: switch to Type=exec rather than forking
Date: Sun, 15 Mar 2026 20:53:42 +0000
Message-ID: <500207.patch.bd67fac8796d@nixpkgs.nixlore.dev>
In-Reply-To: <500207@nixpkgs.nixlore.dev>
References: <500207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500207/commits/bd67fac8796d57f760339e59077ffb5c7c215178
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read [the original PR](https://github.com/NixOS/nixpkgs/pull/7486)
where this service was introduced, and I don't see why we chose `Type=forking`

Type=forking is best avoided if possible. I noticed this because the
daemon's stdout/stderr was being blackholed (which is now no longer the
case). I'm sure there are other reasons to avoid it too.
---
 nixos/modules/services/hardware/actkbd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/actkbd.nix b/nixos/modules/services/hardware/actkbd.nix
index 2f2c77c19981..5a5b4374a96c 100644
--- a/nixos/modules/services/hardware/actkbd.nix
+++ b/nixos/modules/services/hardware/actkbd.nix
@@ -138,8 +138,8 @@ in
         ConditionPathExists = "%I";
       };
       serviceConfig = {
-        Type = "forking";
-        ExecStart = "${pkgs.actkbd}/bin/actkbd -D -c ${configFile} -d %I";
+        Type = "exec";
+        ExecStart = "${pkgs.actkbd}/bin/actkbd -c ${configFile} -d %I";
       };
     };
 
