From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.Wx: make reproducible
Date: Fri, 23 Oct 2026 14:49:40 +0000
Message-ID: <577908.patch.b78d9a013c2b@nixpkgs.nixlore.dev>
In-Reply-To: <577908@nixpkgs.nixlore.dev>
References: <577908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577908/commits/b78d9a013c2b0b577cdabf410aebb58bf8480a11
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4ef3f4317f05..c32a182232bb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38550,6 +38550,23 @@ with self;
         url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-8/debian/patches/wxWidgets_3.2_port.patch";
         hash = "sha256-y9LMpcbm7p8+LZ2Hw3PA2jc7bHAFEu0QRa170XuseKw=";
       })
+      # Four patches to fix reproducibility
+      (fetchpatch {
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-11/debian/patches/0001-Sort-output-of-dumped-dictionaries-for-reproducible-.patch";
+        hash = "sha256-PfYH2C7gscLLj1IYdMSf4x6KsD7Qd1NpeLJnmUbHGiI=";
+      })
+      (fetchpatch {
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-11/debian/patches/0002-Provide-overload-methods-to-XSpp-in-sorted-order.patch";
+        hash = "sha256-/5MVOiWUqKFO+Da3gT8nsAPLe3GwnG222kXygV08KH4=";
+      })
+      (fetchpatch {
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-11/debian/patches/0003-Define-overload-constants-in-sorted-order.patch";
+        hash = "sha256-1qmli/1DgKYt1cSAYzP08MrYviWmmCNN/daATuk70Ow=";
+      })
+      (fetchpatch {
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-11/debian/patches/0004-Define-enum-values-in-sorted-order.patch";
+        hash = "sha256-hKg4mC+rnJBUDRAYqdGuLwUwcQP7qtHbX6pcTN6bTBc=";
+      })
     ];
     # DND.c:453:15: error: incompatible integer to pointer conversion assigning to 'NativeFormat' (aka 'const __CFString *') from 'wxDataFormatId'
     postPatch = ''
