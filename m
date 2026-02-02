From: "Johannes Halbach" <johannes@halbachnet.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obsidian-cli: init at 0.2.2
Date: Mon, 02 Feb 2026 23:43:17 +0000
Message-ID: <486424.patch.7543f20702b5@nixpkgs.nixlore.dev>
In-Reply-To: <486424@nixpkgs.nixlore.dev>
References: <486424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486424/commits/7543f20702b52f2cfbbb61317f9504e7552df62b
X-GitHub-Login: halbachj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-cli/package.nix | 25 ++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ob/obsidian-cli/package.nix

diff --git a/pkgs/by-name/ob/obsidian-cli/package.nix b/pkgs/by-name/ob/obsidian-cli/package.nix
new file mode 100644
index 000000000000..6ce310f8fb37
--- /dev/null
+++ b/pkgs/by-name/ob/obsidian-cli/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "obsidian-cli";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "Yakitrak";
+    repo = "obsidian-cli";
+    rev = "v${version}";
+    hash = "sha256-H7Nm+QwpAD5K1Ltl4irvSI/z3Ct7g3rh2w0Rbka7LwE=";
+  };
+
+  vendorHash = null;          # repo includes vendor/
+  subPackages = [ "." ];      # change to [ "cmd/obsidian-cli" ] if needed
+
+  meta = with lib; {
+    description = "Interact with an Obsidian vault from the terminal";
+    homepage = "https://github.com/Yakitrak/obsidian-cli";
+    license = licenses.mit;
+    mainProgram = "obsidian-cli";
+    platforms = platforms.unix;
+  };
+}
+
