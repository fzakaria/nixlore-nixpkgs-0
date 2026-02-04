From: "nix-julia" <nix-julia@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paqet: init at 1.0.0-alpha.14
Date: Wed, 04 Feb 2026 18:12:22 +0000
Message-ID: <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
In-Reply-To: <487000@nixpkgs.nixlore.dev>
References: <487000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487000/commits/30247bdf3d44d1a9d479a3be4e168c417b2c10fe
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paqet/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pa/paqet/package.nix

diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
new file mode 100644
index 000000000000..033cbb1bbf62
--- /dev/null
+++ b/pkgs/by-name/pa/paqet/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+  installShellFiles,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "paqet";
+  version = "1.0.0-alpha.14";
+  src = fetchFromGitHub {
+    owner = "hanselime";
+    repo = "paqet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U5NBbXkyYcEemKgApNeDvxe3dKAt6HViUXlYcvvK0UU=";
+  };
+
+  vendorHash = "sha256-Vf3bKdhlM4vqzBv5RAwHeShGHudEh1VNTCFxAL/cwLw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  buildInputs = [ libpcap ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/paqet
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd paqet \
+      --bash <($out/bin/paqet completion bash) \
+      --fish <($out/bin/paqet completion fish) \
+      --zsh  <($out/bin/paqet completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+
+  meta = {
+    description = "Bidirectional Packet-level proxy built using raw sockets in Go";
+    mainProgram = "paqet";
+    homepage = "https://github.com/hanselime/paqet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nix-julia ];
+  };
+})
