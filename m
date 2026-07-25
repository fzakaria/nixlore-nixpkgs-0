From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freenet-core: init at 0.2.135
Date: Sat, 25 Jul 2026 16:37:56 +0000
Message-ID: <545671.patch.7678d51bb837@nixpkgs.nixlore.dev>
In-Reply-To: <545671@nixpkgs.nixlore.dev>
References: <545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545671/commits/7678d51bb837fe5df89b19d5c77041a8fd7b3be8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenet-core/package.nix | 57 ++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fr/freenet-core/package.nix

diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
new file mode 100644
index 000000000000..9695a5e8f999
--- /dev/null
+++ b/pkgs/by-name/fr/freenet-core/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  rustc,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "freenet-core";
+  version = "0.2.135";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "freenet";
+    repo = "freenet-core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mmPuq9t20TXjJO78C12gJr6mOK44QfZ8Kq3/ePdle0g=";
+  };
+
+  cargoHash = "sha256-JMzYfn7IFRB1Jq5ME/6QIHuIbuYqzPLV4TYwdtEcIiU=";
+
+  cargoBuildFlags = [ "--package=freenet" ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postPatch = ''
+    substituteInPlace crates/core/build.rs \
+      --replace-fail 'chrono::Utc::now()' \
+        'chrono::TimeZone::timestamp_opt(&chrono::Utc, '$SOURCE_DATE_EPOCH', 0).unwrap()'
+  '';
+
+  # So many of the tests require network connectivity that it isn't
+  # worth trying to skip specific ones
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Peer-to-peer platform for decentralized applications";
+    homepage = "https://freenet.org/";
+    donationPage = "https://freenet.org/donate/";
+    changelog = "https://github.com/freenet/freenet-core/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "freenet";
+    inherit (rustc.meta) platforms;
+  };
+})
