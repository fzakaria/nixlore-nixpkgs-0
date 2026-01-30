From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixhist: init at 1.0.0
Date: Fri, 30 Jan 2026 08:53:47 +0000
Message-ID: <485259.patch.9203c74601aa@nixpkgs.nixlore.dev>
In-Reply-To: <485259@nixpkgs.nixlore.dev>
References: <485259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485259/commits/9203c74601aa398634e5e9b46da7171a633e5fb4
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixhist/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixhist/package.nix

diff --git a/pkgs/by-name/ni/nixhist/package.nix b/pkgs/by-name/ni/nixhist/package.nix
new file mode 100644
index 000000000000..6c78ad610f77
--- /dev/null
+++ b/pkgs/by-name/ni/nixhist/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  xorg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nixhist";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "daskladas";
+    repo = "nixhist";
+    rev = "v${version}";
+    hash = "sha256-Y7GisoFi96I9JeuNw4aKZpfcEZp13A8NfS5vzfsR9Mk=";
+  };
+
+  cargoHash = "sha256-/7JHIU0REuEaPWPSAM5QsW0d6dZz+cCfhlX1ytUH5Lc=";
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    xorg.libxcb
+  ];
+
+  meta = {
+    description = "A TUI for viewing, comparing, and managing NixOS generations";
+    homepage = "https://github.com/daskladas/nixhist";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "nixhist";
+    platforms = lib.platforms.linux;
+  };
+}
