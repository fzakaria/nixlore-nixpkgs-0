From: "Jonathan Stucklen" <stuckj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-update-notifier: init at 0.9.2
Date: Fri, 31 Jul 2026 05:07:58 +0000
Message-ID: <547638.patch.9d679babecae@nixpkgs.nixlore.dev>
In-Reply-To: <547638@nixpkgs.nixlore.dev>
References: <547638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547638/commits/9d679babecaea8b0674c99e3e271c30500b6d84a
X-GitHub-Login: stuckj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System-tray update notifier for flake-based NixOS, in the spirit of Ubuntu's
update-notifier: periodic background checks, a desktop notification when updates
are available, and an apply that goes through polkit rather than silent sudo.

The check downloads nothing. It evaluates the flake against a candidate lock via
`nix eval --reference-lock-file` and compares derivation closures, so nothing is
realised just to find out whether an update exists.

https://github.com/stuckj/nixos-update-notifier

Assisted-by: Claude Code (claude-opus-5)
---
 .../ni/nixos-update-notifier/package.nix      | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-update-notifier/package.nix

diff --git a/pkgs/by-name/ni/nixos-update-notifier/package.nix b/pkgs/by-name/ni/nixos-update-notifier/package.nix
new file mode 100644
index 000000000000..55f3bc248478
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-update-notifier/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  gsettings-desktop-schemas,
+  coreutils,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nixos-update-notifier";
+  version = "0.9.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stuckj";
+    repo = "nixos-update-notifier";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Mj+y1fu9TohFLqNY6K1U0cB0uQULObZwXFfhBPqFpr4=";
+  };
+
+  cargoHash = "sha256-bwmg0mv8MhdPfwz5MJNbO9/Eiy/EK+RiNgBJe8YyY8s=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    gsettings-desktop-schemas
+  ];
+
+  dontWrapGApps = true;
+
+  postInstall = ''
+    install -Dm644 $src/share/applications/nixos-update-notifier.desktop \
+      $out/share/applications/nixos-update-notifier.desktop
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nixos-update-notifier-gtk \
+      "''${gappsWrapperArgs[@]}"
+
+    wrapProgram $out/bin/nixos-update-notifier \
+      --suffix PATH : ${lib.makeBinPath [ coreutils ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "System-tray update notifier for flake-based NixOS systems";
+    homepage = "https://github.com/stuckj/nixos-update-notifier";
+    license = lib.licenses.mit;
+    mainProgram = "nixos-update-notifier";
+    maintainers = with lib.maintainers; [ stuckj ];
+    platforms = lib.platforms.linux;
+  };
+})
