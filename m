From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplelogin-cli: init at 0.3.0
Date: Thu, 28 May 2026 06:50:09 +0000
Message-ID: <525121.patch.d74736b6bfd4@nixpkgs.nixlore.dev>
In-Reply-To: <525121@nixpkgs.nixlore.dev>
References: <525121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525121/commits/d74736b6bfd493ed59267c4e76839936fae57151
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplelogin-cli/package.nix | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/si/simplelogin-cli/package.nix

diff --git a/pkgs/by-name/si/simplelogin-cli/package.nix b/pkgs/by-name/si/simplelogin-cli/package.nix
new file mode 100644
index 000000000000..4df77ca55e24
--- /dev/null
+++ b/pkgs/by-name/si/simplelogin-cli/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "simplelogin-cli";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "mexcool";
+    repo = "simplelogin-cli";
+    rev = "v${version}";
+    hash = "sha256-xArmFEBxigd7/iPp4gaQ6iU3jyKbvSf3NpIl4XcYiQ0=";
+  };
+
+  vendorHash = "sha256-P0+WT/1HKxSLmfDaIeQ8JThPbBuaf59rZjJjxuI+lzg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    $out/bin/gen-man && rm $out/bin/gen-man
+    installManPage man/*.[1-9]
+  '';
+
+  meta = {
+    description = "SimpleLogin cli to manage email aliases from the terminal.";
+    homepage = "https://github.com/mexcool/simplelogin-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ afh ];
+    mainProgram = "simplelogin-cli";
+  };
+}
