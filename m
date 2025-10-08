From: "Hans Tuscher" <htuscher@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onedump: init at 1.10.0
Date: Wed, 08 Oct 2025 22:03:45 +0000
Message-ID: <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
In-Reply-To: <450085@nixpkgs.nixlore.dev>
References: <450085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450085/commits/d118e7aa63eb922e1683c65376e8a65735730953
X-GitHub-Login: htuscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Onedump is a database administration tool for streamlined backup and
restore across multiple databases and storage destinations.

Features:
- Native MySQL dumper with zero dependencies
- Support for MySQL and PostgreSQL databases
- Multiple storage backends: AWS S3, Google Drive, Dropbox, SFTP, local
- MySQL binlog backup/restore and slow log parsing
- YAML-based configuration with S3 config loading support
- Cron scheduling and Slack notifications

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/on/onedump/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/on/onedump/package.nix

diff --git a/pkgs/by-name/on/onedump/package.nix b/pkgs/by-name/on/onedump/package.nix
new file mode 100644
index 000000000000..04f676703e96
--- /dev/null
+++ b/pkgs/by-name/on/onedump/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, stdenv
+,
+}:
+
+buildGoModule rec {
+  pname = "onedump";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "liweiyi88";
+    repo = "onedump";
+    rev = "v${version}";
+    hash = "sha256-hGEuQNTAqxJZ8CxtQbzcyn4fXnwua6jKv98rDf4AJXM=";
+  };
+
+  vendorHash = "sha256-vxLtOajsHHWkxKTW7+nAakb29VwzXbn2A70dUL/X1Ag=";
+
+  # Tests require external binaries like mysqlbinlog and running database instances
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd onedump \
+      --bash <($out/bin/onedump completion bash) \
+      --fish <($out/bin/onedump completion fish) \
+      --zsh <($out/bin/onedump completion zsh)
+  '';
+
+  meta = {
+    description = "Database administration tool for streamlined backup and restore across multiple databases and storage destinations";
+    longDescription = ''
+      Onedump is an open-source database administration tool designed to streamline
+      backup and restore tasks across multiple databases and storage destinations.
+
+      Key features:
+      - Native MySQL dumper with zero dependencies
+      - Support for MySQL and PostgreSQL databases
+      - Multiple storage backends: local filesystem, AWS S3, Google Drive, Dropbox, SFTP
+      - MySQL binlog backup and restore capabilities
+      - MySQL slow log parser
+      - Resumable and concurrent SFTP file transfers
+      - Configurable via YAML with support for loading configs from S3
+      - Cron job scheduling support
+      - Slack notifications
+    '';
+    homepage = "https://github.com/liweiyi88/onedump";
+    changelog = "https://github.com/liweiyi88/onedump/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ htuscher ];
+    mainProgram = "onedump";
+  };
+}
