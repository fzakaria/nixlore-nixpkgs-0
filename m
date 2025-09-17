From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/profiles/minimal: remove redundant lessopen default
Date: Wed, 17 Sep 2025 19:27:15 +0000
Message-ID: <443835.patch.711dec36524a@nixpkgs.nixlore.dev>
In-Reply-To: <443835@nixpkgs.nixlore.dev>
References: <443835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443835/commits/711dec36524a0568d86c28f5f41a6230686981a0
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in 25.05 `programs.less.lessopen.default = null` so no need
to set this in the profile:

  https://github.com/NixOS/nixpkgs/pull/316979
---
 nixos/modules/profiles/minimal.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index e013418c386c..cdae31709812 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -24,8 +24,6 @@ in
   };
 
   programs = {
-    # The lessopen package pulls in Perl.
-    less.lessopen = mkDefault null;
     command-not-found.enable = mkDefault false;
     fish.generateCompletions = mkDefault false;
   };
