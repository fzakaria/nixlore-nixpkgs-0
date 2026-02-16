From: "LeFaucheur0769" <kali.lefaucheur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfetch: init at 0.2.0
Date: Mon, 16 Feb 2026 13:37:06 +0000
Message-ID: <491036.patch.3f6ad69b8563@nixpkgs.nixlore.dev>
In-Reply-To: <491036@nixpkgs.nixlore.dev>
References: <491036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491036/commits/3f6ad69b8563dbbdebd69ba3e868fb994ce0f68b
X-GitHub-Login: LeFaucheur0769
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	new file:   pkgs/by-name/ru/rustfetch/package.nix
	modified:   maintainers/maintainer-list.nix
	modified:   pkgs/by-name/ru/rustfetch/package.nix

	modified:   maintainers/maintainer-list.nix
	new file:   pkgs/by-name/ru/rustfetch/package.nix
---
 maintainers/maintainer-list.nix       |  5 +++
 pkgs/by-name/ru/rustfetch/package.nix | 63 +++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustfetch/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f8159252b10..e775f7f00c9e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14807,6 +14807,11 @@
     githubId = 736291;
     name = "Lee Machin";
   };
+  lefaucheur0769 = {
+    name = "LeFaucheur0769";
+    github = "LeFaucheur0769";
+    githubId = 90474269;
+  };
   legojames = {
     github = "jrobinson-uk";
     githubId = 4701504;
diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
new file mode 100644
index 000000000000..caf03d613690
--- /dev/null
+++ b/pkgs/by-name/ru/rustfetch/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+let
+  platformMap = {
+    x86_64-linux = "rustfetch-x86_64-unknown-linux-gnu.tar.gz";
+    aarch64-linux = "rustfetch-aarch64-unknown-linux-gnu.tar.gz";
+    x86_64-darwin = "rustfetch-x86_64-apple-darwin.tar.gz";
+    aarch64-darwin = "rustfetch-aarch64-apple-darwin.tar.gz";
+  };
+
+  filename =
+    platformMap.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  hashMap = {
+    x86_64-linux = "sha256-STjjBXKt34ws3m8y38wwNwwiW2mZSufSFf22rQ9ywX4=";
+    aarch64-linux = "sha256-G9v/hdoT2kPKB/AF4gSoSoaO/YLH6hxMxX0v4gohqzU=";
+    x86_64-darwin = "sha256-fM4xJv/qcNS1u4W0u2u0ukr4suA3tEsQe0K70xBGeHk=";
+    aarch64-darwin = "sha256-xMTHvro2YkciR99oTQElH+43dmbPfyYjK3Bw1SZigns=";
+  };
+
+  fileHash =
+    hashMap.${stdenv.hostPlatform.system}
+      or (throw "No hash defined for system: ${stdenv.hostPlatform.system}");
+in
+
+stdenv.mkDerivation rec {
+  pname = "rustfetch";
+  version = "0.2.0";
+
+  src = fetchzip {
+    url = "https://github.com/lemuray/rustfetch/releases/download/v${version}/${filename}";
+    hash = fileHash;
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp rustfetch $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A CLI tool designed to fetch system information in the fastest and safest way possible";
+    homepage = "https://github.com/lemuray/rustfetch";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ LeFaucheur0769 ];
+    mainProgram = "rustfetch";
+  };
+}
