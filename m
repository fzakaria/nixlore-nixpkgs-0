From: "notzorua" <zzzzoroa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flakeguard: init at 0.2.0
Date: Sat, 22 Aug 2026 10:12:38 +0000
Message-ID: <555350.patch.af016db52c08@nixpkgs.nixlore.dev>
In-Reply-To: <555350@nixpkgs.nixlore.dev>
References: <555350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555350/commits/af016db52c083269ed9b9810eb4b5771dc589393
X-GitHub-Login: notzorua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flakeguard/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/fl/flakeguard/package.nix

diff --git a/pkgs/by-name/fl/flakeguard/package.nix b/pkgs/by-name/fl/flakeguard/package.nix
new file mode 100644
index 000000000000..4d160f21e87b
--- /dev/null
+++ b/pkgs/by-name/fl/flakeguard/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "flakeguard";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "notzorua";
+    repo = "flakeguard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AjVWBJz6MFldg5XHlUqGLlslSR5N75UKckmy9FySTSE=";
+  };
+
+  vendorHash = null;
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Detect ownership changes of the accounts a flake executes code from";
+    longDescription = ''
+      A flake input such as `github:someone/tool` means that every build
+      downloads and runs code from an account somebody else controls. A typical
+      configuration accumulates dozens of these once transitive inputs are
+      counted.
+
+      GitHub releases an account name when its owner renames, and anyone can
+      then claim it and publish a repository under the old path. This is called
+      repojacking. The lock file's narHash protects the pinned revision, but not
+      the moment somebody updates the input.
+
+      flakeguard reads flake.lock and reports inputs whose repository is gone,
+      moved, archived, stale, or - the case it exists for - whose account was
+      created after the commit the lock file pins, which means the name changed
+      hands. Depth varies by forge: GitHub needs no credentials, GitLab needs a
+      token for the account checks, SourceHut and plain git are limited to
+      reachability and staleness.
+    '';
+    homepage = "https://github.com/notzorua/flakeguard";
+    changelog = "https://github.com/notzorua/flakeguard/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ notzorua ];
+    mainProgram = "flakeguard";
+    platforms = lib.platforms.unix;
+  };
+})
