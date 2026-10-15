From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breathe-cli: init at 1.14.0
Date: Thu, 15 Oct 2026 21:40:32 +0000
Message-ID: <574621.patch.5b7ed07d67ad@nixpkgs.nixlore.dev>
In-Reply-To: <574621@nixpkgs.nixlore.dev>
References: <574621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574621/commits/5b7ed07d67ad19832bfe7c30739580f2bafbda8f
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breathe-cli/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/br/breathe-cli/package.nix

diff --git a/pkgs/by-name/br/breathe-cli/package.nix b/pkgs/by-name/br/breathe-cli/package.nix
new file mode 100644
index 000000000000..f60026f09818
--- /dev/null
+++ b/pkgs/by-name/br/breathe-cli/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "breathe-cli";
+  version = "1.14.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "marekkowalczyk";
+    repo = "breathe-cli";
+    rev = "v${version}";
+    hash = "sha256-kxbR5FLB7zdHm7TzYt9NEP0aZxcAVPH2JOKfYEAQtZs=";
+  };
+
+  format = "other";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 breathe.py $out/bin/breathe
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Paced resonance breathing for vagal tone training";
+    homepage = "https://github.com/marekkowalczyk/breathe-cli";
+    license = lib.licenses.mit;
+    mainProgram = "breathe";
+    maintainers = with lib.maintainers; [ mio ];
+  };
+}
