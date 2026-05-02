From: "guttermonk" <guttermonk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bleamd: init at 0.1.0
Date: Sat, 02 May 2026 23:44:15 +0000
Message-ID: <515999.patch.1656eb843dc0@nixpkgs.nixlore.dev>
In-Reply-To: <515999@nixpkgs.nixlore.dev>
References: <515999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515999/commits/1656eb843dc041f03389e31812af175716d9a47a
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bleamd/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/bl/bleamd/package.nix

diff --git a/pkgs/by-name/bl/bleamd/package.nix b/pkgs/by-name/bl/bleamd/package.nix
new file mode 100644
index 000000000000..a8814640be7e
--- /dev/null
+++ b/pkgs/by-name/bl/bleamd/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "bleamd";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "guttermonk";
+    repo = "bleamd";
+    rev = "v${version}";
+    hash = "sha256-uWh8GaYiLNNmich+/Ir7xTRXBokzKf0HaRHzoQVUccc=";
+  };
+
+  vendorHash = "sha256-s7SEUAt9SJEDm8+1N5cb5+mM9M6H7tAfSzZKczu/60s=";
+
+  meta = {
+    description = "Fast, interactive markdown viewer with search, theming, and clickable links for the terminal";
+    homepage = "https://github.com/guttermonk/bleamd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guttermonk ];
+    mainProgram = "bleamd";
+  };
+}
