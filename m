From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thunderbird-cli-mcp: init at 1.0.2
Date: Thu, 30 Apr 2026 15:10:51 +0000
Message-ID: <515092.patch.f44fb3ff1ead@nixpkgs.nixlore.dev>
In-Reply-To: <515092@nixpkgs.nixlore.dev>
References: <515092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515092/commits/f44fb3ff1eade1f609c2cf82c979eda5470f1984
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../th/thunderbird-cli-mcp/package.nix        | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/th/thunderbird-cli-mcp/package.nix

diff --git a/pkgs/by-name/th/thunderbird-cli-mcp/package.nix b/pkgs/by-name/th/thunderbird-cli-mcp/package.nix
new file mode 100644
index 000000000000..2f721a15fa69
--- /dev/null
+++ b/pkgs/by-name/th/thunderbird-cli-mcp/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "thunderbird-cli-mcp";
+  version = "1.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vitalio-sh";
+    repo = "thunderbird-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jtIXOHjijFkwdh5FWrqdSfEwbEmWQud8Qr2jsTEwJts=";
+  };
+
+  forceEmptyCache = true;
+  dontNpmBuild = true;
+
+  npmWorkspace = "mcp";
+  npmDepsHash = "sha256-ixzfebmKITD1lnPNQq765S1f+i7xBTTWWdZoJOqY7qg=";
+
+  # TODO: revisit this when https://github.com/NixOS/nixpkgs/pull/333759 has landed
+  postInstall = ''
+    rm -rf $out/lib/node_modules/thunderbird-cli/node_modules/thunderbird-cli-bridge
+    rm -rf $out/lib/node_modules/thunderbird-cli/node_modules/.bin/tb
+    rm -rf $out/lib/node_modules/thunderbird-cli/node_modules/.bin/tb-bridge
+    rm -rf $out/lib/node_modules/thunderbird-cli/node_modules/.bin/tb-mcp
+    rm -rf $out/lib/node_modules/thunderbird-cli/node_modules/thunderbird-cli
+    rm -rf $out/lib/node_modules/thunderbird-cli/node_modules/thunderbird-cli-mcp
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MCP server that gives full access to your email through Mozilla Thunderbird";
+    homepage = "https://github.com/vitalio-sh/thunderbird-cli";
+    changelog = "https://github.com/vitalio-sh/thunderbird-cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "tb-mcp";
+    platforms = lib.platforms.all;
+  };
+})
