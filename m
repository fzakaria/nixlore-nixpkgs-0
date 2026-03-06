From: "S Downward" <stephen@stainless.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stl: init at 0.1.0-alpha.79
Date: Fri, 06 Mar 2026 14:41:42 +0000
Message-ID: <497241.patch.7924146645e0@nixpkgs.nixlore.dev>
In-Reply-To: <497241@nixpkgs.nixlore.dev>
References: <497241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497241/commits/7924146645e05607f5e86b2eb32b4e6fb469a63a
X-GitHub-Login: sd-st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stl/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/st/stl/package.nix

diff --git a/pkgs/by-name/st/stl/package.nix b/pkgs/by-name/st/stl/package.nix
new file mode 100644
index 000000000000..291c5c068b28
--- /dev/null
+++ b/pkgs/by-name/st/stl/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  go_1_25,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "stl";
+  version = "0.1.0-alpha.79";
+
+  vendorHash = "sha256-OWfYAhV9jFuRTMtjjMdut2htFcYzjDl/RqgzesOBptk=";
+
+  src = fetchFromGitHub {
+    owner = "stainless-api";
+    repo = "stainless-api-cli";
+    rev = "v${version}";
+    hash = "sha256-PrN4/mJmPgDeMXI5W/pM37uCJUurpkMvYGzSlabXKho=";
+  };
+
+  nativeBuildInputs = [ go_1_25 ];
+
+  doCheck = false;
+
+  meta = {
+    description = "The official CLI for the Stainless REST API";
+    homepage = "https://github.com/stainless-api/stainless-api-cli";
+    license = lib.licenses.asl20;
+    mainProgram = "stl";
+    maintainers = [ lib.maintainers.sd-st ];
+    platforms = lib.platforms.all;
+  };
+}
