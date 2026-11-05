From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetchzip: add mirror test
Date: Thu, 05 Nov 2026 23:09:31 +0000
Message-ID: <583813.patch.3afbc31e505c@nixpkgs.nixlore.dev>
In-Reply-To: <583813@nixpkgs.nixlore.dev>
References: <583813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583813/commits/3afbc31e505c187484180338303a213071dd9247
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/tests.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchzip/tests.nix b/pkgs/build-support/fetchzip/tests.nix
index 66227f0ce6bf..6f633004d2e8 100644
--- a/pkgs/build-support/fetchzip/tests.nix
+++ b/pkgs/build-support/fetchzip/tests.nix
@@ -29,4 +29,9 @@ in
     }";
     sha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
   };
+
+  mirrors = testers.invalidateFetcherByDrvHash fetchzip {
+    url = "mirror://qt/official_releases/qtcreator/20.0/20.0.1/qt-creator-opensource-src-20.0.1.tar.xz";
+    hash = "sha256-CewGKS3EnlpB83uBoSEDNP+yjONGymIw3MOeazQBN8Y=";
+  };
 }
