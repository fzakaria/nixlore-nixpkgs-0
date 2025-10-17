From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frozen-containers: init at 1.2.0-unstable-2025-07-29
Date: Fri, 17 Oct 2025 17:24:27 +0000
Message-ID: <452992.patch.fe1ba330ead0@nixpkgs.nixlore.dev>
In-Reply-To: <452992@nixpkgs.nixlore.dev>
References: <452992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452992/commits/fe1ba330ead05a62a8758af0604b0fb4cfd7b7cb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/fr/frozen-containers/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/fr/frozen-containers/package.nix

diff --git a/pkgs/by-name/fr/frozen-containers/package.nix b/pkgs/by-name/fr/frozen-containers/package.nix
new file mode 100644
index 000000000000..89ff0ad6c745
--- /dev/null
+++ b/pkgs/by-name/fr/frozen-containers/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+stdenv.mkDerivation {
+  pname = "frozen-containers";
+  version = "1.2.0-unstable-2025-07-29";
+
+  src = fetchFromGitHub {
+    owner = "serge-sans-paille";
+    repo = "frozen";
+    rev = "61dce5ae18ca59931e27675c468e64118aba8744";
+    hash = "sha256-zIczBSRDWjX9hcmYWYkbWY3NAAQwQtKhMTeHlYp4BKk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Header-only library that provides 0 cost initialization for immutable containers, fixed-size containers, and various algorithms";
+    homepage = "https://github.com/serge-sans-paille/frozen";
+    maintainers = with lib.maintainers; [
+      marcin-serwin
+      szanko
+    ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+  };
+}
