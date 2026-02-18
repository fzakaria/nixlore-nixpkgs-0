From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: set CGO_ENABLED based on platform in env
Date: Wed, 18 Feb 2026 10:37:56 +0000
Message-ID: <491724.patch.89b9a4d9af33@nixpkgs.nixlore.dev>
In-Reply-To: <491724@nixpkgs.nixlore.dev>
References: <491724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491724/commits/89b9a4d9af33a69f26dd9c53042e8d1d16f3fb64
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
- Darwin: CGO_ENABLED=1 to avoid DNS resolution issues

This fixes the build by using env.CGO_ENABLED instead of a direct
derivation argument, which is required by buildGoModule in modern Nix.

See: https://github.com/hashicorp/terraform/blob/main/BUILDING.md
---
 pkgs/applications/networking/cluster/terraform/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 2541fb2b871e..2a05f192c7f8 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -39,6 +39,12 @@ let
           inherit hash;
         };
 
+        # Set CGO_ENABLED based on platform:
+        # - Linux: CGO_ENABLED=0 for static linking (avoids LTO plugin issues)
+        # - Darwin: CGO_ENABLED=1 to avoid DNS resolution issues
+        # See: https://github.com/hashicorp/terraform/blob/main/BUILDING.md
+        env.CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
+
         ldflags = [
           "-s"
           "-w"
