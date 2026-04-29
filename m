From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] befunge-tools: init at 0-unstable-2025-08-02
Date: Wed, 29 Apr 2026 13:11:58 +0000
Message-ID: <514730.patch.e46880b135f0@nixpkgs.nixlore.dev>
In-Reply-To: <514730@nixpkgs.nixlore.dev>
References: <514730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514730/commits/e46880b135f03211566b9fa129a72d04bc686279
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/befunge-tools/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/be/befunge-tools/package.nix

diff --git a/pkgs/by-name/be/befunge-tools/package.nix b/pkgs/by-name/be/befunge-tools/package.nix
new file mode 100644
index 000000000000..d62c4452fcf1
--- /dev/null
+++ b/pkgs/by-name/be/befunge-tools/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  unstableGitUpdater,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "befunge-tools";
+  version = "0-unstable-2025-08-02";
+
+  src = fetchFromGitHub {
+    owner = "esoterra";
+    repo = "befunge-tools";
+    rev = "a345da9a72670154dfc3de105d7a8297665430c7";
+    hash = "sha256-zhLcZ3+4XaVbFqouHDUSiZ7CSdM0T/PPfqayl6W1elE=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-aylH69J7ISDzBfp7zyC1SUH205+Du75r1TDGnoU/kww=";
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r programs $out/share/
+  '';
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "A collection of command line tools for executing, analyzing, and visualizing Befunge code";
+    homepage = "https://github.com/esoterra/befunge-tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ julm ];
+  };
+})
