From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] eve: init at 2023.02.15
Date: Sat, 30 May 2026 19:16:42 +0000
Message-ID: <526088.patch.9b9d0c9a7d2e@nixpkgs.nixlore.dev>
In-Reply-To: <526088@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088/commits/9b9d0c9a7d2e1554a9ce35afd86a78413d5f423e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/eve/package.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ev/eve/package.nix

diff --git a/pkgs/by-name/ev/eve/package.nix b/pkgs/by-name/ev/eve/package.nix
new file mode 100644
index 000000000000..2c261c6cd345
--- /dev/null
+++ b/pkgs/by-name/ev/eve/package.nix
@@ -0,0 +1,34 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eve";
+  version = "2023.02.15";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jfalcou";
+    repo = "eve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k7dDtLR9PoJp9SR0z4j6uNwm8JOJQiHXbr09kXtRJ7g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    changelog = "https://github.com/jfalcou/eve/releases/tag/${finalAttrs.src.tag}";
+    description = "Expressive Vector Engine";
+    homepage = "https://jfalcou.github.io/eve";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.all;
+  };
+})
