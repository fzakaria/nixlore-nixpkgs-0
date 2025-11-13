From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-run: init at 7
Date: Thu, 13 Nov 2025 21:06:07 +0000
Message-ID: <461371.patch.3ec6a7f2d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <461371@nixpkgs.nixlore.dev>
References: <461371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461371/commits/3ec6a7f2d2ff822985def90201a2126df7fc4c6a
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-run/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-run/package.nix

diff --git a/pkgs/by-name/jj/jj-run/package.nix b/pkgs/by-name/jj/jj-run/package.nix
new file mode 100644
index 000000000000..9efe8e192f5e
--- /dev/null
+++ b/pkgs/by-name/jj/jj-run/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (final: {
+  pname = "jj-run";
+  version = "7";
+
+  src = fetchFromGitHub {
+    owner = "neongreen";
+    repo = "mono";
+    tag = "jj-run--main.${final.version}";
+    hash = "sha256-EHfM8DOp77GC+U3Xa55cnW+QC7g5psZUjCQhr/8dZlE=";
+  };
+
+  subPackages = "jj-run/cmd";
+
+  vendorHash = "sha256-5o7jwiZs9Xn0iXDHMQ5rum9kife4ChbVSljcGPUDOIU=";
+
+  postFixup = "mv $out/bin/cmd $out/bin/jj-run";
+
+  meta = {
+    description = "Jujutsu subcommand to execute shell commands against multiple revisions.";
+    homepage = "https://github.com/neongreen/mono";
+    changelog = "https:github.com/neongreen/mono/releases/tag/jj-run--main.${final.version}";
+    license = lib.licenses.unlicense;
+    mainProgram = "jj-run";
+    maintainers = with lib.maintainers; [ nobbz ];
+    platforms = with lib.platforms; unix;
+  };
+})
