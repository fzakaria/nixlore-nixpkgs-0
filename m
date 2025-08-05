From: "Alex Lyon" <dev@arct.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fix structuredExtraConfig
Date: Tue, 05 Aug 2025 08:34:03 +0000
Message-ID: <431115.patch.64352daf3282@nixpkgs.nixlore.dev>
In-Reply-To: <431115@nixpkgs.nixlore.dev>
References: <431115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431115/commits/64352daf32823aa882b5a301d7097497a4eb44cf
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 65583ad03f29..de7521eeeaa5 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -139,11 +139,11 @@ let
 
       structuredConfigFromPatches = map (
         {
-          extraStructuredConfig ? { },
+          structuredExtraConfig ? { },
           ...
         }:
         {
-          settings = extraStructuredConfig;
+          settings = structuredExtraConfig;
         }
       ) kernelPatches;
 
