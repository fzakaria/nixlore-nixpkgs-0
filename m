From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] balena-compose-parser: init at 0.2.6
Date: Thu, 09 Jul 2026 14:42:43 +0000
Message-ID: <540010.patch.ee3d936b51e9@nixpkgs.nixlore.dev>
In-Reply-To: <540010@nixpkgs.nixlore.dev>
References: <540010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540010/commits/ee3d936b51e926a6a498de91df4cc15720947f64
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ba/balena-compose-parser/package.nix      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ba/balena-compose-parser/package.nix

diff --git a/pkgs/by-name/ba/balena-compose-parser/package.nix b/pkgs/by-name/ba/balena-compose-parser/package.nix
new file mode 100644
index 000000000000..666701c6b78d
--- /dev/null
+++ b/pkgs/by-name/ba/balena-compose-parser/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule rec {
+  __structuredAttrs = true;
+  pname = "balena-compose-parser";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "balena-io-modules";
+    repo = "balena-compose-parser";
+    rev = "v${version}";
+    hash = "sha256-Bpcj3a689CjXmcjccyBzg30bj4+YT2FCvDvnpIy+EdY=";
+  };
+
+  modRoot = "lib";
+  vendorHash = "sha256-t3snmAQe+rbclrvNjmFl9O9KAc5OFU9zH3r+1+B+JI4=";
+
+  meta = {
+    description = "compose-go wrapper for parsing balena-compatible docker-compose.yml files ";
+    homepage = "https://github.com/balena-io-modules/balena-compose-parser";
+    changelog = "https://github.com/balena-io-modules/balena-compose-parser/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      kalebpace
+    ];
+    mainProgram = "balena-compose-parser";
+  };
+}
