From: "marin" <git+jj@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashd: init at v0.2.3
Date: Thu, 13 Aug 2026 04:01:04 +0000
Message-ID: <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
In-Reply-To: <552110@nixpkgs.nixlore.dev>
References: <552110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552110/commits/7ed772560b134f155ca5c8dc52aa0977131f16b7
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashd/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ba/bashd/package.nix

diff --git a/pkgs/by-name/ba/bashd/package.nix b/pkgs/by-name/ba/bashd/package.nix
new file mode 100644
index 000000000000..26c25680b589
--- /dev/null
+++ b/pkgs/by-name/ba/bashd/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-update-script,
+  shellcheck,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bashd";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "matkrin";
+    repo = "bashd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KTfoOEdgPWVe/1HQnBsTOzhZDK1DP5NRiJewTh+DGmg=";
+  };
+
+  vendorHash = "sha256-B4szacVckxUeF0xndHX3T6FnGTF0BkGo9k8uZUWURVM=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  ldflags = [
+    "-X main.VERSION=${finalAttrs.version}"
+  ];
+
+  preFixup = ''
+    wrapProgram "$out/bin/bashd" --prefix PATH : ${lib.makeBinPath [ shellcheck ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/matkrin/bashd";
+    description = "Bash language server";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ supermarin ];
+    mainProgram = "bashd";
+  };
+})
