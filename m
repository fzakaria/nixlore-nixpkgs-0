From: "Tarek-L" <tarek.laib24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] logo-ls-modernized: init at 1.3.7
Date: Tue, 21 Jul 2026 10:50:02 +0000
Message-ID: <544141.patch.ac3709e63b85@nixpkgs.nixlore.dev>
In-Reply-To: <544141@nixpkgs.nixlore.dev>
References: <544141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544141/commits/ac3709e63b85221750af44fc6291951a95108ea2
X-GitHub-Login: Tarek-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/lo/logo-ls-modernized/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/lo/logo-ls-modernized/package.nix

diff --git a/pkgs/by-name/lo/logo-ls-modernized/package.nix b/pkgs/by-name/lo/logo-ls-modernized/package.nix
new file mode 100644
index 000000000000..22b0f98e9d72
--- /dev/null
+++ b/pkgs/by-name/lo/logo-ls-modernized/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "logo-ls-modernized";
+  version = "1.3.7";
+
+  src = fetchFromGitHub {
+    owner = "orhnk";
+    repo = "logo-ls-modernized";
+    rev = "7bf4721811c2b7f08e2dfb7a1b5d40de39a315fa";
+    hash = "sha256-javdn2UODcMXe094qn0KYs/oMTjtMWZCo9bUNH9Bb9c=";
+  };
+
+  proxyVendor = true;
+
+  subPackages = [ "." ];
+
+  vendorHash = "sha256-yEj0A3LLv/l8Iqnvj/H+TA6UPzETr+ph5Y9QcX4nmjw=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Modern ls command with beautiful icons and git integrations written in Go";
+    homepage = "https://github.com/orhnk/logo-ls-modernized";
+    license = licenses.mit;
+    mainProgram = "logo-ls";
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
