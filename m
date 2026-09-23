From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt.nix: support self-repository syntax
Date: Wed, 23 Sep 2026 22:08:05 +0000
Message-ID: <566335.patch.14f0c186e053@nixpkgs.nixlore.dev>
In-Reply-To: <566335@nixpkgs.nixlore.dev>
References: <566335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566335/commits/14f0c186e0535df78da205c7d490d92157005781
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/treefmt.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index a0d4ffbc1ef2..4a62db801333 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -39,6 +39,11 @@
           ".github/workflows/*.yml"
           ".github/workflows/*.yaml"
         ];
+        options = [
+          # Support self-repository syntax
+          ''-ignore=reusable workflow call "\$/.+" at "uses" is not following the format''
+          ''-ignore=specifying action "\$/.+" in invalid format because ref is missing.''
+        ];
       };
 
       biome = {
