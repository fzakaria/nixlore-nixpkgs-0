From: "Kai Berszin" <gh@kai.run>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nylon-wg: init at 0.3.3
Date: Wed, 22 Oct 2025 16:39:44 +0000
Message-ID: <454600.patch.d9f0a664843a@nixpkgs.nixlore.dev>
In-Reply-To: <454600@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600/commits/d9f0a664843a4edb4a97f41cf6ecf2cdea22b512
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nylon-wg/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ny/nylon-wg/package.nix

diff --git a/pkgs/by-name/ny/nylon-wg/package.nix b/pkgs/by-name/ny/nylon-wg/package.nix
new file mode 100644
index 000000000000..2b7f060fab63
--- /dev/null
+++ b/pkgs/by-name/ny/nylon-wg/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  darwin,
+  fetchFromGitHub,
+  installShellFiles,
+  iproute2,
+  stdenv,
+}:
+buildGoModule rec {
+  pname = "nylon-wg";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "encodeous";
+    repo = "nylon";
+    tag = "v${version}";
+    hash = "sha256-l2tSBTdfCmfG8zf/J6b9i7oJyj4FPhABwEj6PNbwsik=";
+  };
+
+  vendorHash = "sha256-az1Qf01x7Mx7lFdp1zNNCELXQf+7/uWMTKGxSK+TRGE=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postPatch =
+    # Replace `Exec("ip"` on linux with absolute path
+    lib.optionalString stdenv.isLinux ''
+      substituteInPlace core/sys_linux.go \
+          --replace-fail "Exec(\"ip\"" "Exec(\"${iproute2}/bin/ip\""
+    ''
+    +
+      # Replace "/sbin/ifconfig" and "/sbin/route" with absolute path
+      lib.optionalString stdenv.isDarwin ''
+        substituteInPlace core/sys_darwin.go \
+            --replace-fail "/sbin/route" "${darwin.network_cmds}/bin/route"
+        substituteInPlace core/sys_darwin.go \
+            --replace-fail "/sbin/ifconfig" "${darwin.network_cmds}/bin/ifconfig"
+      '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd nylon \
+      --bash <($out/bin/nylon completion bash) \
+      --fish <($out/bin/nylon completion fish) \
+      --zsh <($out/bin/nylon completion zsh)
+  '';
+
+  meta = {
+    homepage = "https://github.com/encodeous/nylon";
+    description = "Resilient Overlay Network built from WireGuard";
+    license = lib.licenses.mit;
+    mainProgram = "nylon";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ smephite ];
+  };
+}
