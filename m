From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/piper: relax ProcSubset to all
Date: Mon, 29 Sep 2025 22:31:32 +0000
Message-ID: <447326.patch.3a4e4f6c3db7@nixpkgs.nixlore.dev>
In-Reply-To: <447326@nixpkgs.nixlore.dev>
References: <447326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447326/commits/3a4e4f6c3db746c872d09b856d2cbcf887148bd9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The onnxruntime library wants to query cpuinfo, which fails when the proc
subset is restricted.

Close: #445723
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 39add1192c05..e21b4f881e7f 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -190,7 +190,7 @@ in
             ProtectKernelTunables = true;
             ProtectControlGroups = true;
             ProtectProc = "invisible";
-            ProcSubset = "pid";
+            ProcSubset = "all"; # for onnxruntime, which queries cpuinfo
             RestrictAddressFamilies = [
               "AF_INET"
               "AF_INET6"
