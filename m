From: "sorooris" <10185314+sorooris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyper8: init at 1.0.1
Date: Tue, 30 Jun 2026 17:47:11 +0000
Message-ID: <537137.patch.b42b7c89d063@nixpkgs.nixlore.dev>
In-Reply-To: <537137@nixpkgs.nixlore.dev>
References: <537137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537137/commits/b42b7c89d063b3932e29e6e5ed71a22d25917a2e
X-GitHub-Login: sorooris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyper8/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyper8/package.nix

diff --git a/pkgs/by-name/hy/hyper8/package.nix b/pkgs/by-name/hy/hyper8/package.nix
new file mode 100644
index 000000000000..f957d25de8b8
--- /dev/null
+++ b/pkgs/by-name/hy/hyper8/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyper8";
+  version = "1.0.1";
+
+  src = fetchFromCodeberg {
+    owner = "simonrepp";
+    repo = "hyper8";
+    tag = finalAttrs.version;
+    hash = "sha256-pvtQPL/hPgoKDLYWC/IL04db7Q/FUlgiExthu4xBQEw=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-AQAWGmzixDFfL7wqJJXCvNSYojVtYHRP0zqdj0C8JRE=";
+
+  meta = {
+    homepage = "https://hyper8.org";
+    description = "Static site generator for video publishing.";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    mainProgram = "hyper8";
+  };
+})
