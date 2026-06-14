From: "Farah Finn" <43724242+farahfinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes: init at 2.3.0
Date: Sun, 14 Jun 2026 01:14:31 +0000
Message-ID: <531516.patch.9dc80cccf08c@nixpkgs.nixlore.dev>
In-Reply-To: <531516@nixpkgs.nixlore.dev>
References: <531516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531516/commits/9dc80cccf08c90e6c51b9f21ccd84118416a109f
X-GitHub-Login: farahfinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 25 +++++++++++------
 pkgs/by-name/ze/zennotes/package.nix | 42 ++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ze/zennotes/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3ad79be89fb8..d26dba124e59 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2,15 +2,15 @@
   List of active NixOS maintainers.
    ```nix
    handle = {
-     # Required
-     name = "Your name";
-     github = "GithubUsername";
-     githubId = your-github-id;
+   # Required
+   name = "Your name";
+   github = "GithubUsername";
+   githubId = your-github-id;
 
-     # Optional
-     email = "address@example.org";
-     matrix = "@user:example.org";
-     keys = [ { fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333"; } ];
+   # Optional
+   email = "address@example.org";
+   matrix = "@user:example.org";
+   keys = [ { fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333"; } ];
    };
    ```
 
@@ -34,7 +34,7 @@
    If `github` begins with a numeral, `handle` should be prefixed with an underscore.
    ```nix
    _1example = {
-     github = "1example";
+   github = "1example";
    };
    ```
 
@@ -8730,6 +8730,13 @@
     name = "Fang-Pen Lin";
     keys = [ { fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; } ];
   };
+  farahfinn = {
+    email = "frhahmoud@yahoo.co.uk";
+    name = "Farah Finn";
+    github = "farahfinn";
+    githubId = 43724242;
+    keys = [ { fingerprint = "A298 060D 0083 8D70 37D9 811E 6576 D843 0C9D 9EFE"; } ];
+  };
   fare = {
     email = "fahree@gmail.com";
     github = "fare";
diff --git a/pkgs/by-name/ze/zennotes/package.nix b/pkgs/by-name/ze/zennotes/package.nix
new file mode 100644
index 000000000000..f5deaa0bb0ec
--- /dev/null
+++ b/pkgs/by-name/ze/zennotes/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "zennotes";
+  version = "2.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/ZenNotes/zennotes/releases/download/v${version}/ZenNotes-${version}-linux-x86_64.AppImage";
+    hash = "sha256-IvFGK7n3KQVGETmt6hQUy+bZNTOCkfuwH8ifl4KTxxw=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  passthru = {
+    strictDeps = true;
+    __structuredAttrs = true;
+  };
+
+  extraInstallCommands = ''
+    install -m 444 -D ${
+      appimageTools.extract { inherit pname version src; }
+    }/ZenNotes.desktop $out/share/applications/zennotes.desktop
+    substituteInPlace $out/share/applications/zennotes.desktop \
+    --replace-fail 'Exec=AppRun' 'Exec=${pname}' \
+    --replace-fail 'Icon=ZenNotes' 'Icon=zennotes'
+    install -m 444 -D ${
+      appimageTools.extract { inherit pname version src; }
+    }/ZenNotes.png $out/share/icons/hicolor/512x512/apps/zennotes.png
+  '';
+  meta = {
+    description = "Keyboard-first, markdow-bsed note-taking app";
+    homepage = "https://github.com/ZenNotes/ZenNotes";
+    license = lib.licenses.mit;
+    mainProgram = "zennotes";
+    maintainers = with lib.maintainers; [ farahfinn ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
