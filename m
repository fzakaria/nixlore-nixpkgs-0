From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-webring: init at 2024-12-18
Date: Thu, 02 Oct 2025 16:11:43 +0000
Message-ID: <448026.patch.0c1b30c8aaee@nixpkgs.nixlore.dev>
In-Reply-To: <448026@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026/commits/0c1b30c8aaee99f8761df1d2dfec72027488ca41
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-webring/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/go/go-webring/package.nix

diff --git a/pkgs/by-name/go/go-webring/package.nix b/pkgs/by-name/go/go-webring/package.nix
new file mode 100644
index 000000000000..cd42aaf09475
--- /dev/null
+++ b/pkgs/by-name/go/go-webring/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchgit,
+  lib,
+  nixosTests,
+}:
+buildGoModule {
+  pname = "go-webring";
+  version = "0-unstable-2024-12-18";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~amolith/go-webring";
+    rev = "0b5b1bf21ff91119ea2dd042ee9fe94e9d1cd8d4";
+    hash = "sha256-az6vBOGiZmzfsMjYUacXMHhDeRDmVI/arCKCpHeTcns=";
+  };
+
+  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
+
+  passthru.tests.nixos = nixosTests.go-webring;
+
+  meta = {
+    mainProgram = "go-webring";
+    description = "Simple webring implementation";
+    homepage = "https://git.sr.ht/~amolith/go-webring";
+    license = with lib.licenses; [
+      bsd2
+      cc0
+    ];
+    maintainers = [ lib.maintainers.kmein ];
+  };
+}
