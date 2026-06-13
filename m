From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] acme-redirect: init at 0.8.1
Date: Sat, 13 Jun 2026 04:40:16 +0000
Message-ID: <531236.patch.ce96e1848970@nixpkgs.nixlore.dev>
In-Reply-To: <531236@nixpkgs.nixlore.dev>
References: <531236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531236/commits/ce96e18489703ef6ed86bd9abf67aedf33d23db0
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-redirect/package.nix | 63 +++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ac/acme-redirect/package.nix

diff --git a/pkgs/by-name/ac/acme-redirect/package.nix b/pkgs/by-name/ac/acme-redirect/package.nix
new file mode 100644
index 000000000000..749d88aa181a
--- /dev/null
+++ b/pkgs/by-name/ac/acme-redirect/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  scdoc,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "acme-redirect";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = "acme-redirect";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ksx9uII9xBj6ZhBEXlgf042eyiNhoFm2zhaCl+uJNG4=";
+  };
+
+  cargoHash = "sha256-cdiDQEZkqMRkEmCrZTaaFtcqkLgdPqhdqFUoQcZoGj4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    scdoc
+    installShellFiles
+  ];
+
+  buildInputs = [ openssl ];
+
+  postBuild = "make docs";
+
+  postInstall = ''
+    pushd contrib/docs
+    installManPage acme-redirect.1 acme-redirect.d.5 acme-redirect.conf.5
+    popd
+
+    pushd contrib/systemd
+    install -Dm644 -t $out/usr/lib/systemd/system acme-redirect.service acme-redirect-renew.service acme-redirect-renew.timer
+    pushd $out/usr/lib/systemd/system
+    substituteInPlace  acme-redirect.service acme-redirect-renew.service \
+      --replace-fail '/usr/bin/acme-redirect' $out/bin/acme-redirect
+    popd
+
+    install -Dm644 acme-redirect.sysusers $out/usr/lib/sysusers.d/acme-redirect.conf
+    install -Dm644 acme-redirect.tmpfiles $out/usr/lib/tmpfiles.d/acme-redirect.conf
+    popd
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Tiny http daemon that answers acme challenges and redirects everything else to https";
+    changelog = "https://github.com/kpcyrd/acme-redirect/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    mainProgram = "acme-redirect";
+    maintainers = [ lib.maintainers.haansn08 ];
+  };
+
+})
