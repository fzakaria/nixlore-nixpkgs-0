From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.parquet: init at 0.22
Date: Mon, 30 Mar 2026 10:38:37 +0000
Message-ID: <504957.patch.b7c63a58f36b@nixpkgs.nixlore.dev>
In-Reply-To: <504957@nixpkgs.nixlore.dev>
References: <504957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504957/commits/b7c63a58f36b58728a083a9eab3c54fc1f5b98d9
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell-plugin-parquet/package.nix     | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell-plugin-parquet/package.nix

diff --git a/pkgs/by-name/nu/nushell-plugin-parquet/package.nix b/pkgs/by-name/nu/nushell-plugin-parquet/package.nix
new file mode 100644
index 000000000000..570070892033
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-parquet/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_parquet";
+  version = "0.22";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fdncred";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-TFzYa4jMy664rW+FRKYAcKo+niJg0IcEEyinGrpXbBg=";
+  };
+
+  cargoHash = "sha256-hiiddu/0vjeLTh9G0MpNCLPJ8gq7JvEAw9SLPSrCUVA=";
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  # there are no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin to read and write parquet files";
+    mainProgram = "nu_plugin_parquet";
+    homepage = "https://github.com/fdncred/nu_plugin_parquet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ asakura ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c100cad36f44..220555b6c26a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8554,6 +8554,7 @@ with pkgs;
     skim = callPackage ../by-name/nu/nushell-plugin-skim/package.nix { };
     semver = callPackage ../by-name/nu/nushell-plugin-semver/package.nix { };
     hcl = callPackage ../by-name/nu/nushell-plugin-hcl/package.nix { };
+    parquet = callPackage ../by-name/nu/nushell-plugin-parquet/package.nix { };
     desktop_notifications =
       callPackage ../by-name/nu/nushell-plugin-desktop_notifications/package.nix
         { };
