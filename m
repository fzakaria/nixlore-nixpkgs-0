From: "cowburrs" <cowburrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo 2: init at 1.1
Date: Fri, 09 Jan 2026 06:12:50 +0000
Message-ID: <478307.patch.8d24d869c50d@nixpkgs.nixlore.dev>
In-Reply-To: <478307@nixpkgs.nixlore.dev>
References: <478307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478307/commits/8d24d869c50df26d4a39286884f5d1613df690d4
X-GitHub-Login: cowburrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 +++++
 pkgs/by-name/ex/exo_2/package.nix | 44 +++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ex/exo_2/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6ecb30a5b18a..033e30b6a1b6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5407,6 +5407,12 @@
     githubId = 1573344;
     name = "Andrey Pavlov";
   };
+  cowburrs = {
+    email = "brycetabangcura@gmail.com";
+    github = "cowburrs";
+    githubId = 135399339;
+    name = "Bryce Tabangcura";
+  };
   cpages = {
     email = "page@ruiec.cat";
     github = "cpages";
diff --git a/pkgs/by-name/ex/exo_2/package.nix b/pkgs/by-name/ex/exo_2/package.nix
new file mode 100644
index 000000000000..65734e60448d
--- /dev/null
+++ b/pkgs/by-name/ex/exo_2/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "Exo 2";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "Exo-2.0";
+    rev = "f83ea8a02d3e1d6963ab6e910038521f27e283a2";
+    hash = "sha256-zQ9hb2NH4tPf/G/EQPqpY1oH5QrUyNkzMkEKB/QbOfE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/fonts/truetype fonts/ttf/*.ttf
+    install -Dm444 -t $out/share/fonts/variable fonts/variable/*.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Exo 2 is a complete redrawing of Exo";
+    longDescription = ''
+      Exo 2 is a complete redrawing of Exo, a contemporary
+			geometric sans serif typeface that tries to convey a
+			technological/futuristic feeling while keeping an
+			elegant design. Exo is a very versatile font, so it
+			has 9 weights (the maximum on the web) and each with
+			a true italic version. Exo 2 has a more organic look
+			that will perform much better at small text sizes and
+			in long texts.
+    '';
+    homepage = "https://github.com/googlefonts/Exo-2.0";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ cowburrs ];
+  };
+}
