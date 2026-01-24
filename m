From: "Brett Eisenberg" <brett@librum.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firewarden: init at 1.1.5
Date: Sat, 24 Jan 2026 15:44:28 +0000
Message-ID: <483386.patch.355a3580f7bd@nixpkgs.nixlore.dev>
In-Reply-To: <483386@nixpkgs.nixlore.dev>
References: <483386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483386/commits/355a3580f7bdd89b61092bf113042c901b47f519
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 +++
 pkgs/by-name/fi/firewarden/package.nix | 55 ++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/fi/firewarden/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9698ff3655e..eee1cf980a47 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3880,6 +3880,12 @@
     name = "Joseph Madden";
     keys = [ { fingerprint = "3CF8 E983 2219 AB4B 0E19  158E 6112 1921 C9F8 117C"; } ];
   };
+  brett = {
+    email = "brett@librum.org";
+    github = "brett";
+    githubId = 523;
+    name = "Brett Eisenberg";
+  };
   brettlyons = {
     email = "blyons@fastmail.com";
     github = "brettlyons";
diff --git a/pkgs/by-name/fi/firewarden/package.nix b/pkgs/by-name/fi/firewarden/package.nix
new file mode 100644
index 000000000000..943409531156
--- /dev/null
+++ b/pkgs/by-name/fi/firewarden/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  firejail,
+  networkmanager,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firewarden";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "pigmonkey";
+    repo = "firewarden";
+    tag = version;
+    hash = "sha256-Nq3SIZsw68FI3VkK5QdqdIHkV8tgz/eK5YvsIn0yxaU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 firewarden $out/bin/firewarden
+
+    wrapProgram $out/bin/firewarden \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          firejail
+          networkmanager
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open a program within a private Firejail sandbox";
+    longDescription = ''
+      Firewarden is a bash script that wraps application launches with Firejail
+      sandboxing, creating isolated environments with temporary filesystems.
+      It is particularly useful for mitigating harm caused by opening potentially
+      malicious files, such as PDFs and images.
+    '';
+    homepage = "https://github.com/pigmonkey/firewarden";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.brett ];
+    platforms = lib.platforms.linux;
+    mainProgram = "firewarden";
+  };
+}
