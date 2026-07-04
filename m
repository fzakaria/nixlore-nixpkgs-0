From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puredns: init at 2.1.1
Date: Sat, 04 Jul 2026 12:17:12 +0000
Message-ID: <538356.patch.bc3d434a91e1@nixpkgs.nixlore.dev>
In-Reply-To: <538356@nixpkgs.nixlore.dev>
References: <538356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538356/commits/bc3d434a91e16e8facfba74de3e1c76dd2e4376f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Domain resolver and subdomain bruteforcing tool

https://github.com/d3mondev/puredns
---
 pkgs/by-name/pu/puredns/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pu/puredns/package.nix

diff --git a/pkgs/by-name/pu/puredns/package.nix b/pkgs/by-name/pu/puredns/package.nix
new file mode 100644
index 000000000000..f36d81ef6ab3
--- /dev/null
+++ b/pkgs/by-name/pu/puredns/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch2,
+  makeWrapper,
+  massdns,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "puredns";
+  version = "2.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "d3mondev";
+    repo = "puredns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3I4ZRj0bM6VfdnaG7pG9E4Qw4dpxlX4xJbsOIZu01i0=";
+  };
+
+  vendorHash = "sha256-JB0Xojjh2STXwrpZxCvTgvp80ZLtL0jhhzTsiYOWtIM=";
+
+  overrideModAttrs = _: { patches = finalAttrs.patches; };
+
+  patches = [
+    # https://github.com/d3mondev/puredns/pull/71
+    (fetchpatch2 {
+      name = "bump-go.patch";
+      url = "https://github.com/d3mondev/puredns/commit/4c58955c5d9450b9aecad2213c253a6eb2670c33.patch?full_index=1";
+      hash = "sha256-CzlfN4ld065O7OVI5vILeyvv+jWBbAeweVgkeL80UDY=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    massdns
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [ "-s" ];
+
+  postFixup = ''
+    wrapProgram $out/bin/puredns --prefix PATH : "${lib.makeBinPath [ massdns ]}"
+  '';
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Domain resolver and subdomain bruteforcing tool";
+    homepage = "https://github.com/d3mondev/puredns";
+    changelog = "https://github.com/d3mondev/puredns/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "puredns";
+  };
+})
