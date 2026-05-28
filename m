From: "raiford" <raiford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/llama-swap: remove ProcSubset pid limitation from service config for new performance monitoring feature
Date: Thu, 28 May 2026 13:36:49 +0000
Message-ID: <525209.patch.3ad1669f3385@nixpkgs.nixlore.dev>
In-Reply-To: <525209@nixpkgs.nixlore.dev>
References: <525209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525209/commits/3ad1669f33859ed00aec9277ff473f60ade3845c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New versions of llama-swap have a performance monitoring feature that
needs access to read /proc/meminfo.

(cherry picked from commit 03db03402249ed3925ee987345918ca32783825f)
---
 nixos/modules/services/networking/llama-swap.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index 9cb71732d21c..3739e1b3f5de 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -166,7 +166,6 @@ in
         SystemCallErrorNumber = "EPERM";
         ProtectProc = "invisible";
         ProtectHostname = true;
-        ProcSubset = "pid";
         WorkingDirectory = "/tmp";
       };
     };
