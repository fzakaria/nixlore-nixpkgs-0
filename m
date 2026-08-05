From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli-rs: init
Date: Wed, 05 Aug 2026 21:36:11 +0000
Message-ID: <549679.patch.9579d64389be@nixpkgs.nixlore.dev>
In-Reply-To: <549679@nixpkgs.nixlore.dev>
References: <549679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549679/commits/9579d64389bea24eb7285b4bd4294489044e0a61
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-cli-rs/package.nix | 60 ++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/an/ani-cli-rs/package.nix

diff --git a/pkgs/by-name/an/ani-cli-rs/package.nix b/pkgs/by-name/an/ani-cli-rs/package.nix
new file mode 100644
index 000000000000..bf5b7000a770
--- /dev/null
+++ b/pkgs/by-name/an/ani-cli-rs/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  makeWrapper,
+  syncplay,
+  aria2,
+  mpv,
+  vlc,
+  iina,
+  withMpv ? true,
+  withVlc ? false,
+  withIina ? false,
+  syncSupport ? false,
+}:
+let
+  players = lib.optional withMpv mpv ++ lib.optional withVlc vlc ++ lib.optional withIina iina;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ani-cli-rs";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "vorlie";
+    repo = "ani-cli-rs";
+    tag = finalAttrs.version;
+    hash = "sha256-t7xyuXjJUKPtmY+pxFe/rVRvRpET9dh8ZBLqI1LkcGo=";
+  };
+
+  cargoHash = "sha256-HxWftqADCCSxvuUNu95iUN8dN0mlx9g+GBE1IeJdLOg=";
+
+  checkType = "debug";
+
+  nativeBuildInputs = [ makeWrapper ];
+  runtimeInputs = [
+    aria2
+  ]
+  ++ lib.optional syncSupport syncplay;
+
+  postInstall = ''
+    wrapProgram $out/bin/ani-cli-rs \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs} \
+      ${lib.optionalString (builtins.length players > 0) "--suffix PATH : ${lib.makeBinPath players}"}
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A cross-platform Rust port of ani-cli focused on the current AllAnime workflow";
+    homepage = "https://github.com/vorlie/ani-cli-rs";
+    license = lib.licenses.gpl3Only;
+    changelog = "https://github.com/vorlie/ani-cli-rs/blob/${finalAttrs.version}/release-notes.md";
+    mainProgram = "ani-cli-rs";
+    maintainers = with lib.maintainers; [ kuflierl ];
+  };
+})
