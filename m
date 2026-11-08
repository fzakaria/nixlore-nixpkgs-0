From: "Caio" <274943357+c4i0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] topmatic: init at 1.2.0
Date: Sun, 08 Nov 2026 01:55:35 +0000
Message-ID: <584790.patch.327205617d5e@nixpkgs.nixlore.dev>
In-Reply-To: <584790@nixpkgs.nixlore.dev>
References: <584790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584790/commits/327205617d5e005c8ed26c7b701a3cb56ef8fd31
X-GitHub-Login: c4i0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topmatic/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/to/topmatic/package.nix

diff --git a/pkgs/by-name/to/topmatic/package.nix b/pkgs/by-name/to/topmatic/package.nix
new file mode 100644
index 000000000000..7c21c4b8fc6f
--- /dev/null
+++ b/pkgs/by-name/to/topmatic/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  systemd,
+  topgrade,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "topmatic";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "c4i0b";
+    repo = "topmatic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YNfNY3OK+bvteBiwh/+u+TLfHT/8OmZI1NbgLeIvBFk=";
+  };
+
+  cargoDepsName = finalAttrs.pname;
+  cargoHash = "sha256-OjlMyxi35kBuenepkE6pBxJWAEOMrMAPMXMOKjRrqxw=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [ systemd ];
+
+  postInstall = ''
+    wrapProgram $out/bin/topmatic \
+      --prefix PATH : "${lib.makeBinPath [ topgrade ]}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "User-level scheduled updates powered by topgrade";
+    homepage = "https://github.com/c4i0b/topmatic";
+    changelog = "https://github.com/c4i0b/topmatic/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ c4i0b ];
+    platforms = lib.platforms.linux;
+    mainProgram = "topmatic";
+  };
+})
