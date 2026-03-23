From: =?utf-8?q?Christopher_M=C3=BChl?= <toki@toph.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nerdlog: init at 1.10.0
Date: Mon, 23 Mar 2026 21:44:56 +0000
Message-ID: <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
In-Reply-To: <502829@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829/commits/b33dd986040392a9399245b6bdbb96745891abc8
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdlog/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ne/nerdlog/package.nix

diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
new file mode 100644
index 000000000000..90c3af05adfd
--- /dev/null
+++ b/pkgs/by-name/ne/nerdlog/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libx11,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nerdlog";
+  version = "1.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dimonomid";
+    repo = "nerdlog";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XlzWNeyd+Ar4ArFcN1wkQ0aod6ckAiIb12odK7cf4+s=";
+  };
+
+  vendorHash = "sha256-hvv0dsE1yz85VLaBOE7RWbux8L8kVTihcA1HyyHRYAM=";
+
+  buildInputs = [ libx11 ];
+
+  subPackages = [ "cmd/nerdlog" ];
+
+  ldflags = [
+    "-X github.com/dimonomid/nerdlog/version.version=${finalAttrs.version}"
+    "-X github.com/dimonomid/nerdlog/version.builtBy=nix"
+  ];
+
+  # e2e tests require SSH connections to test hosts
+  checkFlags = [
+    "-skip"
+    "^TestE2E"
+  ];
+
+  doInstallCheck = true;
+  nativeBuildInputs = [ versionCheckHook ];
+
+  # `nerdlog --version` will fail if $HOME is not defined
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/dimonomid/nerdlog/releases/tag/${finalAttrs.src.tag}";
+    description = "Fast, remote-first, multi-host TUI log viewer with timeline histogram";
+    longDescription = ''
+      Nerdlog is a fast, remote-first, multi-host TUI log viewer with timeline histogram
+      and no central server. Loosely inspired by Graylog/Kibana, but without the bloat.
+      Pretty much no setup needed, either.
+    '';
+    homepage = "https://github.com/dimonomid/nerdlog";
+    license = lib.licenses.bsd2;
+    mainProgram = "nerdlog";
+    maintainers = with lib.maintainers; [ tophcodes ];
+  };
+})
