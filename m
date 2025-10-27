From: "Chetan Jangir" <chetanrjj2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blueboy: init at 0.1.0
Date: Mon, 27 Oct 2025 07:29:17 +0000
Message-ID: <456106.patch.bf0a518fd7b0@nixpkgs.nixlore.dev>
In-Reply-To: <456106@nixpkgs.nixlore.dev>
References: <456106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456106/commits/bf0a518fd7b020595b3882e38e30dc7e61c4bd84
X-GitHub-Login: chetanjangir0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueboy/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/bl/blueboy/package.nix

diff --git a/pkgs/by-name/bl/blueboy/package.nix b/pkgs/by-name/bl/blueboy/package.nix
new file mode 100644
index 000000000000..6d2321e08a0c
--- /dev/null
+++ b/pkgs/by-name/bl/blueboy/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  networkmanager,
+}:
+
+buildGoModule rec {
+  pname = "blueboy";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "chetanjangir0";
+    repo = "blueboy";
+    rev = "v${version}";
+    sha256 = "sha256-f9aj0MRdsQPEMhvTwtDyxBEqB1yKJNuP0Yug51ybDhU=";
+  };
+
+  vendorHash = "sha256-4rK69s1uTFBV20endymLw6JEUfrh51bznZEgbujUQls=";
+
+  buildInputs = [ networkmanager ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  meta = with lib; {
+    description = "A simple TUI network manager";
+    homepage = "https://github.com/chetanjangir0/blueboy";
+    license = licenses.mit;
+    maintainers = with maintainers; [ chetanjangir0 ];
+    mainProgram = "blueboy";
+    platforms = platforms.linux;
+  };
+}
