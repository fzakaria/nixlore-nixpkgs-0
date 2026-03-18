From: "DogeTheBeast" <ratiqnarwal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoswitch-virtualenv: init at 3.9.0
Date: Wed, 18 Mar 2026 20:27:17 +0000
Message-ID: <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
In-Reply-To: <501136@nixpkgs.nixlore.dev>
References: <501136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501136/commits/801d8d645b95da937408bb12acfdaaa342acf484
X-GitHub-Login: DogeTheBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/autoswitch-virtualenv/package.nix      | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/au/autoswitch-virtualenv/package.nix

diff --git a/pkgs/by-name/au/autoswitch-virtualenv/package.nix b/pkgs/by-name/au/autoswitch-virtualenv/package.nix
new file mode 100644
index 000000000000..9bb8db0d25d6
--- /dev/null
+++ b/pkgs/by-name/au/autoswitch-virtualenv/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgs,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "autoswitch-virtualenv";
+  version = "3.9.0";
+
+  src = fetchFromGitHub {
+    owner = "MichaelAquilina";
+    repo = "zsh-autoswitch-virtualenv";
+    tag = finalAttrs.version;
+    hash = "sha256-j2YX+OcYbvS2G/KUNzcWbJepm9bZlegp1r8ZjcY6Nnw=";
+  };
+
+  dontBuild = true;
+  nativeBuildInputs = [ installShellFiles ];
+  installPhase = ''
+    install -Dm755 autoswitch_virtualenv.plugin.zsh $out/autoswitch-virtualenv.plugin.zsh
+  '';
+
+  postPatch = ''
+    substituteInPlace ./autoswitch_virtualenv.plugin.zsh \
+      --replace-fail "virtualenv" "${lib.getExe' pkgs.virtualenv "virtualenv"}" \
+      --replace-fail "/usr/bin/stat" "${lib.getExe' pkgs.coreutils "stat"}" \
+      --replace-fail "/bin/rm" "${lib.getExe' pkgs.coreutils "rm"}" \
+      --replace-fail "/bin/ls" "${lib.getExe' pkgs.coreutils "ls"}" \
+      --replace-fail "/bin/mkdir" "${lib.getExe' pkgs.coreutils "mkdir"}"
+  '';
+
+  meta = {
+    description = "ZSH plugin that switches python virtualenvs automatically as you move between directories";
+    homepage = "https://github.com/MichaelAquilina/zsh-autoswitch-virtualenv";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.dogethebeast ];
+  };
+})
