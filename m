From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "[25.05] consul: mark vulnerable"
Date: Mon, 06 Oct 2025 21:23:30 +0000
Message-ID: <449262.patch.5f0ceaddf0bf@nixpkgs.nixlore.dev>
In-Reply-To: <449262@nixpkgs.nixlore.dev>
References: <449262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449262/commits/5f0ceaddf0bfd7810e2b6deca3802a4e2e938701
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b9b552346e873642814d30ea8f55401753d61352.

Not-cherry-picked-because: The commit this was reverting is not on master
---
 pkgs/by-name/co/consul/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 71df08a25c04..93531565716c 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -62,14 +62,5 @@ buildGo125Module rec {
       techknowlogick
     ];
     mainProgram = "consul";
-    knownVulnerabilities = [
-      (lib.concatStringsSep " " [
-        "Note: These issues are fixed in the unstable nixpkgs releases."
-        "They cannot be fixed in the 25.05 release due to incompatible Go versions."
-      ])
-      "Remote authentication bypass (https://github.com/hashicorp/consul/pull/22612)"
-      "Local attacker can see TLS private key in some cases (https://github.com/hashicorp/consul/pull/22626)"
-      "Comparisons of sensitive values may be susceptible to timing attacks (https://github.com/hashicorp/consul/pull/22537)"
-    ];
   };
 }
