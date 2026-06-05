From: "user71424q" <127671064+user71424q@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokapi-cli: init at 2.2.4
Date: Fri, 05 Jun 2026 18:45:11 +0000
Message-ID: <528534.patch.5d577a23854f@nixpkgs.nixlore.dev>
In-Reply-To: <528534@nixpkgs.nixlore.dev>
References: <528534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528534/commits/5d577a23854f47129c434b203175809a079279ef
X-GitHub-Login: user71424q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokapi-cli/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/go/gokapi-cli/package.nix

diff --git a/pkgs/by-name/go/gokapi-cli/package.nix b/pkgs/by-name/go/gokapi-cli/package.nix
new file mode 100644
index 000000000000..3b98e52f12d3
--- /dev/null
+++ b/pkgs/by-name/go/gokapi-cli/package.nix
@@ -0,0 +1,32 @@
+{ gokapi }:
+
+gokapi.overrideAttrs (old: {
+  __structuredAttrs = true;
+
+  pname = "gokapi-cli";
+
+  preBuild = "";
+
+  subPackages = [
+    "cmd/cli-uploader"
+  ];
+
+  postInstall = ''
+    mv "$out/bin/cli-uploader" "$out/bin/gokapi-cli"
+  '';
+
+  nativeInstallCheckInputs = [ ];
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/gokapi-cli" help | grep -q "Gokapi CLI"
+
+    runHook postInstallCheck
+  '';
+
+  meta = old.meta // {
+    description = "CLI uploader and downloader for Gokapi";
+    mainProgram = "gokapi-cli";
+  };
+})
