From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telemt: init at 3.3.15
Date: Wed, 18 Mar 2026 14:57:36 +0000
Message-ID: <501040.patch.1a502d3da6e0@nixpkgs.nixlore.dev>
In-Reply-To: <501040@nixpkgs.nixlore.dev>
References: <501040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501040/commits/1a502d3da6e088ac27815d6eb105ea4b7ead6b9d
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/te/telemt/package.nix

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
new file mode 100644
index 000000000000..14543fe40c18
--- /dev/null
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "telemt";
+  version = "3.3.15";
+
+  src = fetchFromGitHub {
+    owner = "telemt";
+    repo = "telemt";
+    tag = version;
+    hash = "sha256-pydVq+6ggg11UOJaHu1/YSsTkPwfm0DkD5y7VCmC0E8=";
+  };
+
+  cargoHash = "sha256-JfG4lFeQDekw0taNQknEQyw5sMyNZrtcL2qvz5K9u20=";
+
+  meta = {
+    mainProgram = "telemt";
+    description = "MTProxy for Telegram on Rust + Tokio";
+    homepage = "https://github.com/telemt/telemt";
+    maintainers = with lib.maintainers; [ r4v3n6101 ];
+  };
+}
