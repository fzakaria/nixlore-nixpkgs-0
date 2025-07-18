From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellystat: init at 1.1.6
Date: Fri, 18 Jul 2025 03:33:52 +0000
Message-ID: <426270.patch.a76772272ebd@nixpkgs.nixlore.dev>
In-Reply-To: <426270@nixpkgs.nixlore.dev>
References: <426270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426270/commits/a76772272ebd1cd3c48dfa07769437be1ebcf53d
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellystat/js-port.patch | 13 +++++++
 pkgs/by-name/je/jellystat/package.nix   | 51 +++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/je/jellystat/js-port.patch
 create mode 100644 pkgs/by-name/je/jellystat/package.nix

diff --git a/pkgs/by-name/je/jellystat/js-port.patch b/pkgs/by-name/je/jellystat/js-port.patch
new file mode 100644
index 000000000000..1239cf23eb99
--- /dev/null
+++ b/pkgs/by-name/je/jellystat/js-port.patch
@@ -0,0 +1,13 @@
+diff --git a/backend/server.js b/backend/server.js
+index 8d4b82a..72bb5db 100644
+--- a/backend/server.js
++++ b/backend/server.js
+@@ -52,7 +52,7 @@ const ensureSlashes = (url) => {
+   return url;
+ };
+ 
+-const PORT = 3000;
++const PORT = process.env.JS_PORT || 3000;
+ const LISTEN_IP = process.env.JS_LISTEN_IP || "0.0.0.0";
+ const JWT_SECRET = process.env.JWT_SECRET;
+ const BASE_NAME = process.env.JS_BASE_URL ? ensureSlashes(process.env.JS_BASE_URL) : "";
\ No newline at end of file
diff --git a/pkgs/by-name/je/jellystat/package.nix b/pkgs/by-name/je/jellystat/package.nix
new file mode 100644
index 000000000000..d0a88302fb64
--- /dev/null
+++ b/pkgs/by-name/je/jellystat/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "jellystat";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "CyferShepard";
+    repo = "jellystat";
+    tag = finalAttrs.version;
+    hash = "sha256-a6lJfVAqswpyNhBxIsWpDyd3j3vk25pipRi9e1a07wI=";
+  };
+
+  npmDepsHash = "sha256-kUg0zGnajvol4nIjp28vMWAFuVPkR5E2x9uThvB7bmg=";
+
+  # If https://github.com/CyferShepard/Jellystat/pull/346 is ever merged, this can be removed
+  patches = [ ./js-port.patch ];
+
+  preInstall = ''
+    mkdir $out
+    mkdir $out/backend
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R ./dist $out/dist
+    cp -R ./node_modules $out
+    cp -R $src/backend/ $out
+
+    # $out/backend/server.js requires ../../package.json
+    cp package.json $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Free and open source Statistics App for Jellyfin";
+    homepage = "https://github.com/CyferShepard/Jellystat";
+    changelog = "https://github.com/CyferShepard/Jellystat/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kashw2 ];
+  };
+})
