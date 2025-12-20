From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sandhole: init at 0.8.6
Date: Sat, 20 Dec 2025 18:10:39 +0000
Message-ID: <472775.patch.01a4d6e008d5@nixpkgs.nixlore.dev>
In-Reply-To: <472775@nixpkgs.nixlore.dev>
References: <472775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472775/commits/01a4d6e008d5d6763ffef2eda1239f1ebf99e648
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandhole/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sa/sandhole/package.nix

diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
new file mode 100644
index 000000000000..db07bc647913
--- /dev/null
+++ b/pkgs/by-name/sa/sandhole/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+  rustPlatform,
+  cmake,
+  perl,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "sandhole";
+  version = "0.8.6";
+
+  src = fetchFromGitHub {
+    owner = "EpicEric";
+    repo = "sandhole";
+    tag = "v${version}";
+    hash = "sha256-30ltOQLobRy/M1v+0jFpBmH5ZkTmkZ+mQP7BX5RKo2s=";
+  };
+
+  # All integration tests require networking.
+  postPatch = ''
+    echo "fn main() {}" > tests/integration/main.rs
+  '';
+
+  cargoHash = "sha256-BE7y4VlvINWdJM4/36CDn4YxPWUQnT22YJtcvjup0Ec=";
+
+  buildInputs = [ cmake ];
+  nativeBuildInputs = [ perl ];
+
+  useNextest = true;
+  checkFlags = [
+    # Some unit tests require networking.
+    "--skip"
+    "login"
+  ];
+
+  passthru.tests = nixosTests.sandhole;
+
+  meta = {
+    description = "Expose HTTP/SSH/TCP services through SSH port forwarding";
+    longDescription = ''
+      A reverse proxy that just works with an OpenSSH client.
+      No extra software required to beat NAT!
+    '';
+    homepage = "https://sandhole.com.br";
+    changelog = "https://github.com/EpicEric/sandhole/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "sandhole";
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
