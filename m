From: "Waelwindows" <waelwindows9922@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govctl: init at 0.3.0
Date: Sat, 31 Jan 2026 21:35:42 +0000
Message-ID: <485738.patch.39f4a3a2bf8c@nixpkgs.nixlore.dev>
In-Reply-To: <485738@nixpkgs.nixlore.dev>
References: <485738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485738/commits/39f4a3a2bf8c8a585075bd7529cbc589b8563bf3
X-GitHub-Login: Waelwindows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/govctl/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/go/govctl/package.nix

diff --git a/pkgs/by-name/go/govctl/package.nix b/pkgs/by-name/go/govctl/package.nix
new file mode 100644
index 000000000000..f68637ad231b
--- /dev/null
+++ b/pkgs/by-name/go/govctl/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "govctl";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "govctl-org";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-eNteRJSghzIKApmDAUJGUlPVe8WxNUD7LhWx9sKEUW4=";
+  };
+
+  cargoHash = "sha256-IWS4V4dBEFSf3S5osnexbj856WVspyANcaPE6VDbSXg=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.isLinux [ openssl ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    homepage = "https://github.com/govctl-org/govctl";
+    description = "Opinionated CLI tool to enforce RFC-driven AI coding";
+    license = licenses.mit;
+    maintainers = with maintainers; [ waelwindows ];
+    mainProgram = "govctl";
+  };
+}
