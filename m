From: "skewballfox" <joshua.ferguson@noetic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] taws: init at 1.2.1
Date: Sun, 05 Apr 2026 00:43:30 +0000
Message-ID: <506812.patch.b9f8e4acbd27@nixpkgs.nixlore.dev>
In-Reply-To: <506812@nixpkgs.nixlore.dev>
References: <506812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506812/commits/b9f8e4acbd2710047fc41873dade21e9890c23e4
X-GitHub-Login: skewballfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  9 +++++
 pkgs/by-name/ta/taws/package.nix | 57 ++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ta/taws/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58ec22733bd2..d80d81af30a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25244,6 +25244,15 @@
     githubId = 617130;
     keys = [ { fingerprint = "C4F7 46C7 B560 38D8 210F  0288 5877 DEE9 7428 557F"; } ];
   };
+  skewballfox = {
+    # Required
+    name = "Joshua Ferguson";
+    github = "skewballfox";
+    githubId = 29311431;
+
+    email = "joshua.fergson.273@gmail.com";
+    keys = [ { fingerprint = "36CD F972 E044 DB6D 68E3  162D F92A FF72 AFCE 13A8"; } ];
+  };
   skohtv = {
     name = "Skoh";
     email = "contact@skoh.dev";
diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
new file mode 100644
index 000000000000..23350e8dcdf1
--- /dev/null
+++ b/pkgs/by-name/ta/taws/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  makeWrapper,
+  ssm-session-manager-plugin  ? null,
+  stdenv,
+  testers,
+  nix-update-script,
+  taws
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "taws";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "huseyinbabal";
+    repo = "taws";
+    rev = "cce20b064f758feb263fc266a83473f5b96ed741";
+    hash = "sha256-76dC5ZLhQkItqGdWkq+U8mzimjDAAkzzpopx8ZPHCx4=";
+  };
+
+  cargoHash = "sha256-62Pk1RRx0eErGWNCYEyw0jFoNp97a+1kn5brgd81P5k=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optional (ssm-session-manager-plugin != null) makeWrapper;
+
+  buildInputs = [ openssl ];
+
+  postInstall = lib.optionalString (ssm-session-manager-plugin != null) ''
+    wrapProgram $out/bin/taws \
+      --prefix PATH : ${lib.makeBinPath [ ssm-session-manager-plugin ]}
+  '';
+
+
+  
+
+  # adapting the test from k9s since it's a similar tool
+  passthru = {
+    tests.version = testers.testVersion {
+      package = taws;
+      command = "HOME=$(mktemp -d) taws --version";
+      inherit (finalAttrs) version;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Terminal UI for AWS — navigate, observe, and manage AWS resources";
+    homepage = "https://github.com/huseyinbabal/taws";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ skewballfox ];
+    mainProgram = "taws";
+  };
+})
