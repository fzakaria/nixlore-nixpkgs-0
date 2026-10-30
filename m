From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e57inspector: fix build
Date: Fri, 30 Oct 2026 11:38:33 +0000
Message-ID: <580946.patch.32f75773e60d@nixpkgs.nixlore.dev>
In-Reply-To: <580946@nixpkgs.nixlore.dev>
References: <580946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580946/commits/32f75773e60d666f95ef2c4b78922c213456162b
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e5/e57inspector/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/e5/e57inspector/package.nix b/pkgs/by-name/e5/e57inspector/package.nix
index 3b9305bc3af6..9bc2c146940f 100644
--- a/pkgs/by-name/e5/e57inspector/package.nix
+++ b/pkgs/by-name/e5/e57inspector/package.nix
@@ -33,6 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/nh2/e57inspector/commit/a5a899ee58952ffc2971d18b3734ea405e0020f3.patch";
       hash = "sha256-QRUv0CvX+OdH88CzI/6XjPXnAVIsf6N/Ix/qqCsSaRw=";
     })
+    # support newer gcc
+    # Remove with next release (see https://github.com/sisakat/e57inspector/pull/9)
+    (fetchpatch {
+      name = "e57inspector-support-gcc-15.patch";
+      url = "https://github.com/sisakat/e57inspector/commit/87a13fa08cd07bb91f2ee1e224f5bd4c58b27d04.patch";
+      hash = "sha256-ITGMt0ATnsIdh02DUkQXGA1XkxLtubjJTegK72ADFrE=";
+    })
   ];
 
   postPatch = ''
