From: "yueyinqiu" <me@yueyinqiu.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxy-switchboard-client: init at 0.3.1
Date: Mon, 30 Nov 2026 13:44:32 +0000
Message-ID: <595568.patch.789a53a585bd@nixpkgs.nixlore.dev>
In-Reply-To: <595568@nixpkgs.nixlore.dev>
References: <595568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595568/commits/789a53a585bd27715d6556a23bb66e58ab8f3a24
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yueyinqiu/ProxySwitchboard

Assisted-by: pi (deepseek-v4-pro-0813)
---
 .../pr/proxy-switchboard-client/deps.json     |  7 ++++
 .../pr/proxy-switchboard-client/package.nix   | 37 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxy-switchboard-client/deps.json
 create mode 100644 pkgs/by-name/pr/proxy-switchboard-client/package.nix

diff --git a/pkgs/by-name/pr/proxy-switchboard-client/deps.json b/pkgs/by-name/pr/proxy-switchboard-client/deps.json
new file mode 100644
index 000000000000..1d0bea5b982c
--- /dev/null
+++ b/pkgs/by-name/pr/proxy-switchboard-client/deps.json
@@ -0,0 +1,7 @@
+[
+  {
+    "pname": "CliFx",
+    "version": "3.0.0",
+    "hash": "sha256-RMHRAQ2SQB8G3GLzG5WGKNkWNJdLCwkedSoT0iKv9gk="
+  }
+]
\ No newline at end of file
diff --git a/pkgs/by-name/pr/proxy-switchboard-client/package.nix b/pkgs/by-name/pr/proxy-switchboard-client/package.nix
new file mode 100644
index 000000000000..4e6f8f00850d
--- /dev/null
+++ b/pkgs/by-name/pr/proxy-switchboard-client/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "proxy-switchboard-client";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "yueyinqiu";
+    repo = "ProxySwitchboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KLWhU9NZxJwwc+u76k2b6kTs0a2NX1Oxr4rYMlPljwQ=";
+  };
+
+  projectFile = "src/ProxySwitchboard.Client/ProxySwitchboard.Client.csproj";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  nugetDeps = ./deps.json;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI client for the ProxySwitchboard proxy server";
+    homepage = "https://github.com/yueyinqiu/ProxySwitchboard";
+    license = lib.licenses.mit;
+    mainProgram = "ProxySwitchboard.Client";
+    maintainers = [ lib.maintainers.yueyinqiu ];
+  };
+})
