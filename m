From: "cedev-1" <121963179+cedev-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sshm: init at 1.10.0
Date: Wed, 08 Oct 2025 16:46:42 +0000
Message-ID: <449990.patch.ab731f6125c0@nixpkgs.nixlore.dev>
In-Reply-To: <449990@nixpkgs.nixlore.dev>
References: <449990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449990/commits/ab731f6125c0dfbc82682c480fae5382af893672
X-GitHub-Login: cedev-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshm/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshm/package.nix

diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
new file mode 100644
index 000000000000..c0a4ee336dae
--- /dev/null
+++ b/pkgs/by-name/ss/sshm/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sshm";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "Gu1llaum-3";
+    repo = "sshm";
+    tag = "v${version}";
+    hash = "sha256-tDaRRZXj0XJ8XpCxs2b6Bm3qvfcE8t9CfR3mxuOrPDM=";
+  };
+
+  vendorHash = "sha256-aU/+bxcETs/Jq5FVAdiioyuc1AufvWeiqFQ7uo1cK1k=";
+
+  subPackages = [ "." ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/Gu1llaum-3/sshm/cmd.AppVersion=${version}"
+  ];
+
+  meta = {
+    description = "Terminal UI to manage and connect to SSH hosts";
+    mainProgram = "sshm";
+    homepage = "https://github.com/Gu1llaum-3/sshm";
+    changelog = "https://github.com/Gu1llaum-3/sshm/releases/tag/${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cedev-1 ];
+  };
+}
