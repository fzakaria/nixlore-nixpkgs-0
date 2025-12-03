From: "tonybtw" <tonybtw@tonybtw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oxwm: init at 0.9.0
Date: Wed, 03 Dec 2025 06:02:58 +0000
Message-ID: <467382.patch.53089a1e715e@nixpkgs.nixlore.dev>
In-Reply-To: <467382@nixpkgs.nixlore.dev>
References: <467382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467382/commits/53089a1e715e3c0fd3e025cfec1b160c423f4411
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxwm/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxwm/package.nix

diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
new file mode 100644
index 000000000000..e9de0f4fa38c
--- /dev/null
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libX11,
+  libXft,
+  libXrender,
+  freetype,
+  fontconfig,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxwm";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "tonybanters";
+    repo = "oxwm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zVYYRGe5ZIR1AJgKZi9s403NKM7hKAqhEbNWYSkgpT0=";
+  };
+
+  cargoHash = "sha256-Rs8eGR8WY7qOPM0rfu6lTNDl6TVMR+rrIc6Ub+M7vfs=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libX11
+    libXft
+    libXrender
+    freetype
+    fontconfig
+  ];
+
+  # tests require a running X server
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postInstall = ''
+    install -Dm644 resources/oxwm.desktop -t $out/share/xsessions
+    install -Dm644 resources/oxwm.1 -t $out/share/man/man1
+    install -Dm644 templates/oxwm.lua -t $out/share/oxwm
+  '';
+
+  passthru.providedSessions = [ "oxwm" ];
+
+  meta = {
+    description = "Dynamic window manager written in Rust, inspired by dwm";
+    homepage = "https://github.com/tonybanters/oxwm";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tonybanters ];
+    platforms = lib.platforms.linux;
+    mainProgram = "oxwm";
+  };
+})
