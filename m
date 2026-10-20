From: "svistoi" <svistoi@zohomailcloud.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: pin pybind11 dependency to 3.0.4
Date: Tue, 20 Oct 2026 01:27:38 +0000
Message-ID: <576186.patch.969a35eb7382@nixpkgs.nixlore.dev>
In-Reply-To: <576186@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186/commits/969a35eb7382a6fd291845a5b45a77470cbf26be
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 61d85723be15..fa3e77744f3b 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -40,7 +40,11 @@ let
     ps: with ps; [
       cython
       distutils
-      pybind11
+      # pybind11 3.1.0 runs precall hooks before argument conversion, so OpenVINO's
+      # conditional_keep_alive fires for rejected overloads and breaks the ov.Tensor
+      # bindings. Remove this pin as soon as
+      # https://github.com/pybind/pybind11/pull/6183 is released.
+      pybind11_3_0
       setuptools
       sphinx
       wheel
