From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 03:03:13 +0000
Message-ID: <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
In-Reply-To: <519627@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627/commits/c438390efaf574d2f5c8004c5980833583cbd8e3
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-secret-bridge/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-secret-bridge/package.nix

diff --git a/pkgs/by-name/ni/nix-secret-bridge/package.nix b/pkgs/by-name/ni/nix-secret-bridge/package.nix
new file mode 100644
index 000000000000..f3e0776bb70a
--- /dev/null
+++ b/pkgs/by-name/ni/nix-secret-bridge/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  sops,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-secret-bridge";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Mutasem-mk4";
+    repo = "nix-secret-bridge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5HuQfJWO9zUz9qYhaEtoTWZJIZWupXHy87osg7FMyqg=";
+  };
+
+  cargoHash = "sha256-F7/9++8i03Ku0/Kbfu/eP6q91IBO5oWJwU8ZEZc8GDU=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/nix-secret-bridge" \
+      --prefix PATH : ${lib.makeBinPath [ sops ]}
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Bootstrap secret bridge for NixOS disko LUKS keys";
+    longDescription = ''
+      nix-secret-bridge decrypts age or SOPS-encrypted bootstrap secrets in
+      the installer environment and exposes the plaintext only on tmpfs so
+      disko can consume LUKS keys before the target NixOS system has booted.
+    '';
+    homepage = "https://github.com/Mutasem-mk4/nix-secret-bridge";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers."mutasem-mk4" ];
+    mainProgram = "nix-secret-bridge";
+    platforms = lib.platforms.linux;
+  };
+})
