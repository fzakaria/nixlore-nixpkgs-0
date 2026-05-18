From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnst: init at 0.2.0-alpha2
Date: Mon, 18 May 2026 04:36:01 +0000
Message-ID: <521435.patch.c2d4a104caea@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435/commits/c2d4a104caea4fca5f879796c568bb28a8f945db
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnst/package.nix | 51 ++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnst/package.nix

diff --git a/pkgs/by-name/dn/dnst/package.nix b/pkgs/by-name/dn/dnst/package.nix
new file mode 100644
index 000000000000..1d14757abe54
--- /dev/null
+++ b/pkgs/by-name/dn/dnst/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dnst";
+  version = "0.2.0-alpha2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NLnetLabs";
+    repo = "dnst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OpyOnBddbIdnJLchY5y2oMqK5JSXCTF8cC5KstJ7pnc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    makeWrapper
+  ];
+  buildInputs = [ openssl ];
+
+  cargoHash = "sha256-y048tMh5wBjAB7I8FK3pETn0j9S/h893JZb9sbOBdbo=";
+
+  postInstall = ''
+    mkdir -p $out/libexec
+    mv $out/bin/ldns $out/libexec
+    for tool in key2ds keygen notify nsec3-hash signzone; do
+      makeWrapper $out/libexec/ldns $out/bin/ldns-$tool --add-flag ldns-$tool
+    done
+
+    installManPage doc/manual/build/man/*.1
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Toolset to assist DNS operators with zone and nameserver maintenance";
+    mainProgram = "dnst";
+    homepage = "https://nlnetlabs.nl/projects/domain/dnst/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
