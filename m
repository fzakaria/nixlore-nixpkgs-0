From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rememory: init at 0.0.7
Date: Tue, 10 Feb 2026 16:37:36 +0000
Message-ID: <489136.patch.e079dd013513@nixpkgs.nixlore.dev>
In-Reply-To: <489136@nixpkgs.nixlore.dev>
References: <489136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489136/commits/e079dd013513c4d6614171659658fa5acacb2657
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rememory/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/re/rememory/package.nix

diff --git a/pkgs/by-name/re/rememory/package.nix b/pkgs/by-name/re/rememory/package.nix
new file mode 100644
index 000000000000..7c4ad637985f
--- /dev/null
+++ b/pkgs/by-name/re/rememory/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  pkgs,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "rememory";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "eljojo";
+    repo = "rememory";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MI2ono5hcEm+4oXq1HvSoNOZc8ALMV00dyo7JK80dnM=";
+  };
+
+  vendorHash = "sha256-/PnlHXAYlcR5jIKD5qwjKfv6/JldCXaorPSpW8GKXYo=";
+  proxyVendor = true;
+
+  nativeBuildInputs = with pkgs; [
+    esbuild
+  ];
+
+  preBuild = ''
+    make wasm
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    $out/bin/rememory doc $out/share/man/man1
+  '';
+
+  subPackages = [ "cmd/rememory" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://eljojo.github.io/rememory";
+    description = "Tool that encrypts files and splits the decryption key among trusted friends using Shamir's Secret Sharing";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rixxc ];
+    platforms = lib.platforms.all;
+  };
+})
