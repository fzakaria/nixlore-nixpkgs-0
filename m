From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeno: init at 2.0.15
Date: Thu, 18 Sep 2025 03:25:11 +0000
Message-ID: <443941.patch.4238e9a06934@nixpkgs.nixlore.dev>
In-Reply-To: <443941@nixpkgs.nixlore.dev>
References: <443941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443941/commits/4238e9a0693499a75babfaaf608506c30afaeda5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeno/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ze/zeno/package.nix

diff --git a/pkgs/by-name/ze/zeno/package.nix b/pkgs/by-name/ze/zeno/package.nix
new file mode 100644
index 000000000000..fb0eee22c3cf
--- /dev/null
+++ b/pkgs/by-name/ze/zeno/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "zeno";
+  version = "2.0.15";
+
+  src = fetchFromGitHub {
+    owner = "internetarchive";
+    repo = "Zeno";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NLvpPM5AQx4svAFrZ+be+Xr0bErOg3Q8y2YxdpX9lYs=";
+  };
+
+  vendorHash = "sha256-sUd4rRq5KEbdj5Z6igmDeN1E2q9NXgyed0F4hW8De6E=";
+
+  env.CGO_ENABLED = true;
+  ldFlags = [
+    "-s"
+    "-w"
+  ];
+
+  # Attempts to access internet
+  doCheck = false;
+
+  meta = {
+    description = "State-of-the-art web crawler";
+    longDescription = ''
+      Zeno is a web crawler designed to operate wide crawls or to simply
+      archive one web page. Zeno's key concepts are: portability,
+      performance, simplicity. With an emphasis on performance.
+    '';
+    homepage = "https://github.com/internetarchive/Zeno";
+    changelog = "https://github.com/internetarchive/Zeno/releases/tag/v${finalAttrs.version}";
+    mainProgram = "Zeno";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.RossSmyth ];
+  };
+})
