From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pamixer: fix build against icu76
Date: Sun, 12 Oct 2025 06:06:20 +0000
Message-ID: <451245.patch.08d6410fa645@nixpkgs.nixlore.dev>
In-Reply-To: <451245@nixpkgs.nixlore.dev>
References: <451245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451245/commits/08d6410fa64567c25ceed2fd5b3702fe3f570906
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pamixer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/pamixer/package.nix b/pkgs/by-name/pa/pamixer/package.nix
index cab4a6e0d8af..f629e7d5cd35 100644
--- a/pkgs/by-name/pa/pamixer/package.nix
+++ b/pkgs/by-name/pa/pamixer/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-LbRhsW2MiTYWSH6X9Pz9XdJdH9Na0QCO8CFmlzZmDjQ=";
   };
 
+  postPatch = ''
+    # icu76 headers (included via cxxopts) require c++17 features
+    substituteInPlace meson.build \
+      --replace-fail 'cpp_std=c++11' 'cpp_std=c++17'
+  '';
+
   nativeBuildInputs = [
     pkg-config
     meson
