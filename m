From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readium: init at 0.10.1
Date: Tue, 28 Jul 2026 02:31:49 +0000
Message-ID: <546525.patch.e3da729836e8@nixpkgs.nixlore.dev>
In-Reply-To: <546525@nixpkgs.nixlore.dev>
References: <546525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546525/commits/e3da729836e88ef0f786b62fcc254b0ea037fd53
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readium/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/re/readium/package.nix

diff --git a/pkgs/by-name/re/readium/package.nix b/pkgs/by-name/re/readium/package.nix
new file mode 100644
index 000000000000..2d312ed259d5
--- /dev/null
+++ b/pkgs/by-name/re/readium/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "readium";
+  version = "0.10.1";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "readium";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1MavPoM84W2mA5wKpxJkfoHLAsiTXapc1aRZ+jnnXvs=";
+  };
+
+  vendorHash = "sha256-7hWl7OPqFuEhnIn1oBI8kMcXwkhqTLkOV/NBQUoqqSQ=";
+
+  ldflags = [ "-X=github.com/readium/cli/internal/version.Version=v${finalAttrs.version}" ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/readium
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "CLI utility with support for a wide range of commands for ebooks, comics and audiobooks";
+    homepage = "https://github.com/readium/cli/";
+    changelog = "https://github.com/readium/cli/blob/develop/CHANGELOG.MD";
+    license = lib.licenses.bsd3;
+    mainProgram = "readium";
+    maintainers = with lib.maintainers; [ CodeF53 ];
+  };
+})
