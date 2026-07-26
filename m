From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sessiond: init at 0.1.1
Date: Sun, 26 Jul 2026 21:29:16 +0000
Message-ID: <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
In-Reply-To: <546074@nixpkgs.nixlore.dev>
References: <546074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546074/commits/1d838ddcdade2bfe022385d915dd1b83e4df082f
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/se/sessiond/package.nix

diff --git a/pkgs/by-name/se/sessiond/package.nix b/pkgs/by-name/se/sessiond/package.nix
new file mode 100644
index 000000000000..255c9bec1245
--- /dev/null
+++ b/pkgs/by-name/se/sessiond/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  linux-pam,
+  pkg-config,
+  rustPlatform,
+  withConsoleKit ? true,
+  installShellFiles,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "sessiond";
+  version = "0.1.1";
+
+  cargoHash = "sha256-i5F9WJD6hMjgiAM43iR4+ZQKZmwtKhEY8uZ0KleNqE8=";
+
+  src = fetchgit {
+    url = "https://tangled.org/did:plc:vj3bxta3i3cp26nn46yideoh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8NFNFuolp0zqtBmEeI5ZP4aAmzdUMHNYwvm7esOoS8A=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    linux-pam
+  ];
+
+  buildFeatures = lib.optionals withConsoleKit [
+    "consolekit"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/security
+    mv $out/lib/libpam.so $out/lib/security/pam_sessiond.so
+    mv $out/bin/daemon $out/bin/sessiond
+    mv $out/bin/ctl $out/bin/sessionctl
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sessionctl \
+      --bash <($out/bin/sessionctl completions bash) \
+      --zsh <($out/bin/sessionctl completions zsh) \
+      --fish <($out/bin/sessionctl completions fish) \
+      --nushell <($out/bin/sessionctl completions nushell)
+  ''
+  + lib.optionalString withConsoleKit ''
+    install -Dm644 data/dbus-1/system.d/org.freedesktop.ConsoleKit.conf \
+      $out/share/dbus-1/system.d/org.freedesktop.ConsoleKit.conf
+  '';
+
+  meta = {
+    description = "Session and seat management daemon";
+    homepage = "https://tangled.org/r0chd.pl/sessiond";
+    license = lib.licenses.gpl3Only;
+    maintainers = builtins.attrValues { inherit (lib.maintainers) r0chd; };
+    platforms = lib.platforms.linux;
+  };
+})
