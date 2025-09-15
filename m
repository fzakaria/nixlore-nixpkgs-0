From: "Kumpelinus" <linus@kump.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moribito: init at 0.2.6
Date: Mon, 15 Sep 2025 14:14:46 +0000
Message-ID: <443173.patch.2c837c087e4a@nixpkgs.nixlore.dev>
In-Reply-To: <443173@nixpkgs.nixlore.dev>
References: <443173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443173/commits/2c837c087e4acb36d1c962d6b544316877b28d1e
X-GitHub-Login: Kumpelinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal LDAP explorer (MIT). CGO + xorg.libX11 on Linux for clipboard.
---
 pkgs/by-name/mo/moribito/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mo/moribito/package.nix

diff --git a/pkgs/by-name/mo/moribito/package.nix b/pkgs/by-name/mo/moribito/package.nix
new file mode 100644
index 000000000000..57ef085d5b89
--- /dev/null
+++ b/pkgs/by-name/mo/moribito/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  libx11,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "moribito";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "ericschmar";
+    repo = "moribito";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/p7RVsz9jjPTVkEjhDsSHQmYVOsvpbb1APLGQYVjgiU=";
+  };
+
+  vendorHash = "sha256-O5OmVP5aGlc8Bz2nVAAkhCdTuonB9yXGSz5FO3FxJ1I=";
+
+  subPackages = [ "cmd/moribito" ];
+
+  # Clipboard support
+  env.CGO_ENABLED = 1;
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal LDAP explorer";
+    homepage = "https://github.com/ericschmar/moribito";
+    changelog = "https://github.com/ericschmar/moribito/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kumpelinus ];
+    mainProgram = "moribito";
+  };
+})
