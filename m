From: "yueyinqiu" <me@yueyinqiu.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxy-switchboard-server: init at 0.3.1
Date: Mon, 30 Nov 2026 13:44:33 +0000
Message-ID: <595568.patch.387461cc0b26@nixpkgs.nixlore.dev>
In-Reply-To: <595568@nixpkgs.nixlore.dev>
References: <595568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595568/commits/387461cc0b263c622d94f29a73ca34a1d7699de8
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yueyinqiu/ProxySwitchboard

Assisted-by: pi (deepseek-v4-pro-0813)
---
 .../pr/proxy-switchboard-server/deps.json     | 22 +++++++++++
 .../pr/proxy-switchboard-server/package.nix   | 38 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxy-switchboard-server/deps.json
 create mode 100644 pkgs/by-name/pr/proxy-switchboard-server/package.nix

diff --git a/pkgs/by-name/pr/proxy-switchboard-server/deps.json b/pkgs/by-name/pr/proxy-switchboard-server/deps.json
new file mode 100644
index 000000000000..bab6841678e5
--- /dev/null
+++ b/pkgs/by-name/pr/proxy-switchboard-server/deps.json
@@ -0,0 +1,22 @@
+[
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.6.2",
+    "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
+  },
+  {
+    "pname": "CliFx",
+    "version": "3.0.0",
+    "hash": "sha256-RMHRAQ2SQB8G3GLzG5WGKNkWNJdLCwkedSoT0iKv9gk="
+  },
+  {
+    "pname": "CliWrap",
+    "version": "3.10.4",
+    "hash": "sha256-Imb2SFLSr0QZgM0A1jhtAhqdXU1tAEUd0xkdCMR/gYw="
+  },
+  {
+    "pname": "Titanium.Web.Proxy",
+    "version": "5.6.0",
+    "hash": "sha256-cS8bBc/XvzbMMv8Flup+9K7cWyOrp8e1mXSREFTAx9o="
+  }
+]
\ No newline at end of file
diff --git a/pkgs/by-name/pr/proxy-switchboard-server/package.nix b/pkgs/by-name/pr/proxy-switchboard-server/package.nix
new file mode 100644
index 000000000000..9e8a7e61d8b7
--- /dev/null
+++ b/pkgs/by-name/pr/proxy-switchboard-server/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "proxy-switchboard-server";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "yueyinqiu";
+    repo = "ProxySwitchboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KLWhU9NZxJwwc+u76k2b6kTs0a2NX1Oxr4rYMlPljwQ=";
+  };
+
+  projectFile = "src/ProxySwitchboard.Server/ProxySwitchboard.Server.csproj";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
+
+  nugetDeps = ./deps.json;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local proxy server whose upstream can be switched on the fly";
+    homepage = "https://github.com/yueyinqiu/ProxySwitchboard";
+    license = lib.licenses.mit;
+    mainProgram = "ProxySwitchboard.Server";
+    maintainers = [ lib.maintainers.yueyinqiu ];
+  };
+})
