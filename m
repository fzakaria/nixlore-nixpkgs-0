From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotmplfmt: init at 1.0.22
Date: Mon, 08 Dec 2025 20:58:02 +0000
Message-ID: <469099.patch.43bc4e675498@nixpkgs.nixlore.dev>
In-Reply-To: <469099@nixpkgs.nixlore.dev>
References: <469099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469099/commits/43bc4e675498cf6aa71dc30778abf792d48d9b92
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotmplfmt/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/go/gotmplfmt/package.nix

diff --git a/pkgs/by-name/go/gotmplfmt/package.nix b/pkgs/by-name/go/gotmplfmt/package.nix
new file mode 100644
index 000000000000..60d7b95c7286
--- /dev/null
+++ b/pkgs/by-name/go/gotmplfmt/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gotmplfmt";
+  version = "1.0.22";
+
+  src = fetchFromGitHub {
+    owner = "miekg";
+    repo = "gotmplfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-87TcSEV4tJXf7a9Sml5H7mdVGYd4z7yJRxdkZFYm5DQ=";
+  };
+
+  vendorHash = "sha256-uPqabZgQGQulf+F3BvMLhv4O0h5jOq12F7K60u5xjtA=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage gotmplfmt.1
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fmt Go HTML templates";
+    homepage = "https://github.com/miekg/gotmplfmt";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ tetov ];
+  };
+})
