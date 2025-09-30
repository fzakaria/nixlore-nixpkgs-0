From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] doctest: fix cygwin build
Date: Tue, 30 Sep 2025 16:25:07 +0000
Message-ID: <447520.patch.eb85f9a42451@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/eb85f9a42451f81481c549c267b4b5077212ef7d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doctest/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doctest/package.nix b/pkgs/by-name/do/doctest/package.nix
index 6eae43308fbf..6aa3bdc8b3b4 100644
--- a/pkgs/by-name/do/doctest/package.nix
+++ b/pkgs/by-name/do/doctest/package.nix
@@ -25,7 +25,12 @@ stdenv.mkDerivation rec {
       excludes = [ ".github/workflows/main.yml" ];
       hash = "sha256-kOBy0om6MPM2vLXZjNLXiezZqVgNr/viBI7mXrOZts8=";
     })
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin (fetchpatch {
+    name = "doctest-fix-cygwin-tests.patch";
+    url = "https://github.com/doctest/doctest/commit/0e174a246558a8f5ef7299a3fd870c30281fd8d1.patch";
+    hash = "sha256-M7ByNFHCUb0ahsfNr4oUGTbR45qfdS9d5N8bGdQl/+Q=";
+  });
 
   nativeBuildInputs = [ cmake ];
 
