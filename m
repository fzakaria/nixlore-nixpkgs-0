From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-agent-mux: init at v0.2.0
Date: Sun, 18 Jan 2026 22:45:43 +0000
Message-ID: <481456.patch.28a74224af39@nixpkgs.nixlore.dev>
In-Reply-To: <481456@nixpkgs.nixlore.dev>
References: <481456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481456/commits/28a74224af39610cfe8f631fe03d22131fa84027
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-agent-mux/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ss/ssh-agent-mux/package.nix

diff --git a/pkgs/by-name/ss/ssh-agent-mux/package.nix b/pkgs/by-name/ss/ssh-agent-mux/package.nix
new file mode 100644
index 000000000000..d33864f444bd
--- /dev/null
+++ b/pkgs/by-name/ss/ssh-agent-mux/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssh,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ssh-agent-mux";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "overhacked";
+    repo = "ssh-agent-mux";
+    rev = "v${version}";
+    hash = "sha256-tIGrENlZcT9fGke6MRnsLsmm+kb0Mm3C6DckkZi8hpE=";
+  };
+
+  cargoHash = "sha256-u5kGYCYDvEhSuGOLnhdt9IpRwzllXbSJDwY1XzpHBCc=";
+
+  nativeCheckInputs = [ openssh ];
+
+  meta = {
+    description = "A proxy that multiplexes SSH agent requests to multiple upstream agents";
+    homepage = "https://github.com/overhacked/ssh-agent-mux";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kalbasit ];
+    mainProgram = "ssh-agent-mux";
+  };
+}
