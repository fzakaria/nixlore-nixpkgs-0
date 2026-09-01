From: "Jeff Rescignano" <jeffr@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atmos: fix Darwin build with 1Password SDK dependency
Date: Tue, 01 Sep 2026 16:45:16 +0000
Message-ID: <558848.patch.ab49151dad43@nixpkgs.nixlore.dev>
In-Reply-To: <558848@nixpkgs.nixlore.dev>
References: <558848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558848/commits/ab49151dad43ff86c7b299b14e28f9cff1b37184
X-GitHub-Login: JeffResc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index da9b82ec7165..1be9c20e1bc7 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -16,7 +16,9 @@ buildGoModule (finalAttrs: {
     hash = "sha256-8jTwgmqoz4/W61JvCnoIq+l0eFTmU+Y5aaYqUivfDXo=";
   };
 
-  vendorHash = "sha256-Mzi4xP9cDmdnOYaVWfKaWnZ/HM/rCbdgPb+gBBTrASE=";
+  vendorHash = "sha256-509+T+GmHreCI6h+EoLkBlAIMIoJ+m4wx/2Dca7Wvdw=";
+
+  proxyVendor = true;
 
   env.CGO_ENABLED = 0; # Compiles a pure statically linked Go binary.
 
