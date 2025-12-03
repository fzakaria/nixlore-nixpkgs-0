From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dms-shell: init at 0.6.2
Date: Wed, 03 Dec 2025 08:59:42 +0000
Message-ID: <467407.patch.45a96143a1a3@nixpkgs.nixlore.dev>
In-Reply-To: <467407@nixpkgs.nixlore.dev>
References: <467407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467407/commits/45a96143a1a34b85a2285414133bb0b6d2bf1aae
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms-shell/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/dm/dms-shell/package.nix

diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
new file mode 100644
index 000000000000..a9ad173a1c62
--- /dev/null
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  procps,
+  nix-update-script,
+  bashNonInteractive,
+}:
+
+buildGoModule rec {
+  pname = "dms-shell";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "AvengeMedia";
+    repo = "DankMaterialShell";
+    tag = "v${version}";
+    hash = "sha256-dLbiTWsKoF0if/Wqet/+L90ILdAaBqp+REGOou8uH3k=";
+  };
+
+  sourceRoot = "${src.name}/core";
+
+  vendorHash = "sha256-nc4CvEPfJ6l16/zmhnXr1jqpi6BeSXd3g/51djbEfpQ=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
+  subPackages = [ "cmd/dms" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/quickshell
+    cp -r ${src}/quickshell $out/share/quickshell/dms
+
+    wrapProgram $out/bin/dms --add-flags "-c $out/share/quickshell/dms"
+
+    install -Dm644 ${src}/quickshell/assets/systemd/dms.service \
+      $out/lib/systemd/user/dms.service
+    substituteInPlace $out/lib/systemd/user/dms.service \
+      --replace-fail /usr/bin/dms $out/bin/dms \
+      --replace-fail /usr/bin/pkill ${procps}/bin/pkill
+
+    substituteInPlace $out/share/quickshell/dms/Modules/Greetd/assets/dms-greeter \
+      --replace-fail /bin/bash ${bashNonInteractive}/bin/bash
+
+    installShellCompletion --cmd dms \
+      --bash <($out/bin/dms completion bash) \
+      --fish <($out/bin/dms completion fish) \
+      --zsh <($out/bin/dms completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Desktop shell for wayland compositors built with Quickshell & GO";
+    homepage = "https://danklinux.com";
+    changelog = "https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luckshiba ];
+    mainProgram = "dms";
+    platforms = lib.platforms.linux;
+  };
+}
