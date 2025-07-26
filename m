From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/newt: minor option description improvements
Date: Sat, 26 Jul 2025 12:34:19 +0000
Message-ID: <428592.patch.c749b0211c71@nixpkgs.nixlore.dev>
In-Reply-To: <428592@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592/commits/c749b0211c7152d9037e2f55649fd124ae45b616
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of double line breaks in the description of the environmentFile
option was causing display issues in search.nixos.org.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/services/networking/newt.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
index 9caa45351958..3241554d2bf7 100644
--- a/nixos/modules/services/networking/newt.nix
+++ b/nixos/modules/services/networking/newt.nix
@@ -48,17 +48,19 @@ in
         };
         description = "Settings for Newt module, see [Newt CLI docs](https://github.com/fosrl/newt?tab=readme-ov-file#cli-args) for more information.";
       };
-
-      # provide path to file to keep secrets out of the nix store
       environmentFile = lib.mkOption {
         type = with lib.types; nullOr path;
         default = null;
         description = ''
           Path to a file containing sensitive environment variables for Newt. See <https://docs.fossorial.io/Newt/overview#cli-args>
           These will overwrite anything defined in the config.
-          The file should contain environment-variable assignments like:
+
+          The file should contain environment variable assignments similar to the following:
+
+          ```
           NEWT_ID=2ix2t8xk22ubpfy
           NEWT_SECRET=nnisrfsdfc7prqsp9ewo1dvtvci50j5uiqotez00dgap0ii2
+          ```
         '';
       };
     };
