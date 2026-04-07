From: "Samuel Bozeman" <sbozeman@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordreaper: init at 2.3.1
Date: Tue, 07 Apr 2026 16:38:25 +0000
Message-ID: <507653.patch.56c0ca3eb4e1@nixpkgs.nixlore.dev>
In-Reply-To: <507653@nixpkgs.nixlore.dev>
References: <507653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507653/commits/56c0ca3eb4e1d6723a4f6299a46f172d8bfcbc12
X-GitHub-Login: SamuelBozeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordreaper/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/wo/wordreaper/package.nix

diff --git a/pkgs/by-name/wo/wordreaper/package.nix b/pkgs/by-name/wo/wordreaper/package.nix
new file mode 100644
index 000000000000..e745d842e07c
--- /dev/null
+++ b/pkgs/by-name/wo/wordreaper/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "wordreaper";
+  version = "2.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Nemorous";
+    repo = "wordreaper";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pZpKL2FHnbuYCMkaVYqo3SuIUvbepgE39byYHcbPo3M=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    colorama
+    beautifulsoup4
+    requests
+    tqdm
+    psutil
+    wordninja
+  ];
+
+  doCheck = false; # upstream has no tests
+
+  postInstall = ''
+    chmod +x $out/${python3Packages.python.sitePackages}/word_reaper/bin/*.bin
+  '';
+
+  meta = {
+    description = "Scrape targeted wordlists for password cracking using CSS selectors";
+    homepage = "https://github.com/Nemorous/wordreaper";
+    changelog = "https://github.com/Nemorous/wordreaper/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.SamuelBozeman ];
+    mainProgram = "wordreaper";
+  };
+})
