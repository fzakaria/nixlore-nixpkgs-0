From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: change imageFile option type
Date: Thu, 04 Dec 2025 21:07:12 +0000
Message-ID: <467928.patch.8e7bfe4efd93@nixpkgs.nixlore.dev>
In-Reply-To: <467928@nixpkgs.nixlore.dev>
References: <467928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467928/commits/8e7bfe4efd93f17c033069808e6f3838866de190
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should not be a strict requirement that the value of `imageFile`
is an output path, any path (including nested files in output paths) to
a valid image file should work.
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 24337cb6f8d7..5b3576c97acd 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -30,7 +30,7 @@ let
         };
 
         imageFile = mkOption {
-          type = with types; nullOr package;
+          type = with types; nullOr pathInStore;
           default = null;
           description = ''
             Path to an image file to load before running the image. This can
