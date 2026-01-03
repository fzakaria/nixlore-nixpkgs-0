From: "Andrew Gazelka" <andrew.gazelka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sif: init at 0-unstable-2026-01-03
Date: Sat, 03 Jan 2026 19:42:43 +0000
Message-ID: <476680.patch.179fd489a88c@nixpkgs.nixlore.dev>
In-Reply-To: <476680@nixpkgs.nixlore.dev>
References: <476680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476680/commits/179fd489a88ca481bdf06aa7caac5c24703ad34b
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/si/sif/package.nix

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
new file mode 100644
index 000000000000..fe1cdf753388
--- /dev/null
+++ b/pkgs/by-name/si/sif/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "sif";
+  version = "0-unstable-2026-01-03";
+
+  src = fetchFromGitHub {
+    owner = "vmfunc";
+    repo = "sif";
+    rev = "6df11f82840d3bf28e94e05dd76a984442f36d58";
+    hash = "sha256-IoP3sfjim6DCUxdL3Lgm1Z3zrIqnWZPNjDn0wVjLtV0=";
+  };
+
+  vendorHash = "sha256-ztKXnOjZS/jMxsRjtF0rIZ3lKv4YjMdZd6oQFRuAtR4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = {
+    description = "Modular pentesting toolkit written in Go";
+    homepage = "https://github.com/vmfunc/sif";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ andrewgazelka ];
+    mainProgram = "sif";
+  };
+}
