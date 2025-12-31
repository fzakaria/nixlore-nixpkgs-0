From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sandhole: init at 0.8.6
Date: Wed, 31 Dec 2025 10:41:34 +0000
Message-ID: <475557.patch.9b9b533dcd89@nixpkgs.nixlore.dev>
In-Reply-To: <475557@nixpkgs.nixlore.dev>
References: <475557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475557/commits/9b9b533dcd89fe56d5387614588085c7178af872
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandhole/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/sa/sandhole/package.nix

diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
new file mode 100644
index 000000000000..fa10203be944
--- /dev/null
+++ b/pkgs/by-name/sa/sandhole/package.nix
@@ -0,0 +1,53 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  perl,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sandhole";
+  version = "0.8.6";
+
+  src = fetchFromGitHub {
+    owner = "EpicEric";
+    repo = "sandhole";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-30ltOQLobRy/M1v+0jFpBmH5ZkTmkZ+mQP7BX5RKo2s=";
+  };
+
+  cargoHash = "sha256-BE7y4VlvINWdJM4/36CDn4YxPWUQnT22YJtcvjup0Ec=";
+
+  # All integration tests require networking.
+  postPatch = ''
+    echo "fn main() {}" > tests/integration/main.rs
+  '';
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
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Expose HTTP/SSH/TCP services through SSH port forwarding";
+    longDescription = ''
+      A reverse proxy that just works with an OpenSSH client.
+      No extra software required to beat NAT!
+    '';
+    homepage = "https://sandhole.com.br";
+    changelog = "https://github.com/EpicEric/sandhole/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "sandhole";
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
