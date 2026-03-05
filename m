From: "qaaxaap" <1515784026@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-grotesk: init at 2.0.0
Date: Thu, 05 Mar 2026 10:35:25 +0000
Message-ID: <496845.patch.64714414e410@nixpkgs.nixlore.dev>
In-Reply-To: <496845@nixpkgs.nixlore.dev>
References: <496845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496845/commits/64714414e410de15649c66679d8c5fc00e31a284
X-GitHub-Login: Qaaxaap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 24 +++++++++++-------
 pkgs/by-name/sp/space-grotesk/package.nix | 31 +++++++++++++++++++++++
 2 files changed, 46 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/sp/space-grotesk/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d6e278b5f87e..fb680862736d 100644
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
 
@@ -21844,6 +21844,12 @@
     githubId = 315234;
     name = "Serge Bazanski";
   };
+  qaaxaap = {
+    email = "1515784026@qq.com";
+    github = "qaaxaap";
+    githubId = 175310223;
+    name = "KangNing Lei";
+  };
   qaidvoid = {
     email = "contact@qaidvoid.dev";
     github = "qaidvoid";
diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
new file mode 100644
index 000000000000..2102ea65e055
--- /dev/null
+++ b/pkgs/by-name/sp/space-grotesk/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "space-grotesk";
+  version = "2.0.0";
+
+  src = fetchzip {
+    url = "https://github.com/floriankarsten/space-grotesk/releases/download/${finalAttrs.version}/SpaceGrotesk-${finalAttrs.version}.zip";
+    hash = "sha256-niwd5E3rJdGmoyIFdNcK5M9A9P2rCbpsyZCl7CDv7I8=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/fonts/opentype
+    find . -type f \( -name "*.otf" -o -name "*.ttf" \) -exec cp -v {} $out/share/fonts/opentype/ \;
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A proportional sans-serif typeface variant based on Space Mono";
+    homepage = "https://github.com/floriankarsten/space-grotesk";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ qaaxaap ];
+  };
+})
