From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] optee-os: enable __structuredAttrs
Date: Mon, 17 Aug 2026 13:22:52 +0000
Message-ID: <553657.patch.4ab27d8f3721@nixpkgs.nixlore.dev>
In-Reply-To: <553657@nixpkgs.nixlore.dev>
References: <553657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553657/commits/4ab27d8f37217402c37fa309567a8cc1baabf033
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by nixpkgs-vet NPV-166 for new packages. This applies to all
instances built via buildOptee, including the existing QEMU ones.

Assisted-by: Claude Code with DeepSeek v4 Pro
---
 pkgs/misc/optee-os/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index e3ae0d25a8d8..416e87b3dd46 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -55,6 +55,7 @@ let
         ];
 
         strictDeps = true;
+        __structuredAttrs = true;
 
         enableParallelBuilding = true;
 
