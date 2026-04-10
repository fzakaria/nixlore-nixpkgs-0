From: "j10c" <blyb1739@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonoscli: init at 0.1.0
Date: Fri, 10 Apr 2026 15:38:55 +0000
Message-ID: <508651.patch.c3fee6350608@nixpkgs.nixlore.dev>
In-Reply-To: <508651@nixpkgs.nixlore.dev>
References: <508651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508651/commits/c3fee6350608b2645c60b74a5ca0097638981a07
X-GitHub-Login: j10ccc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/so/sonoscli/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/so/sonoscli/package.nix

diff --git a/pkgs/by-name/so/sonoscli/package.nix b/pkgs/by-name/so/sonoscli/package.nix
new file mode 100644
index 000000000000..c4d1b94dd650
--- /dev/null
+++ b/pkgs/by-name/so/sonoscli/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sonoscli";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "steipete";
+    repo = "sonoscli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ouRJ0Rr+W5Kx9BltgW29Jo1Jq7Hb/un4XBkq+0in9o=";
+  };
+
+  vendorHash = "sha256-hocnLCzWN8srQcO3BMNkd2lt0m54Qe7sqAhUxVZlz1k=";
+
+  subPackages = [ "cmd/sonos" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sonos \
+      --bash <($out/bin/sonos completion bash) \
+      --fish <($out/bin/sonos completion fish) \
+      --zsh  <($out/bin/sonos completion zsh)
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Control Sonos speakers from your terminal over LAN (UPnP/SOAP)";
+    longDescription = ''
+      sonoscli is a modern Go CLI to control Sonos speakers over your local
+      network using UPnP/SOAP. Features include reliable SSDP discovery,
+      coordinator-aware playback controls, grouping, queue management,
+      favorites, scenes, Spotify integration via SMAPI, and live event watching.
+    '';
+    homepage = "https://github.com/steipete/sonoscli";
+    changelog = "https://github.com/steipete/sonoscli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "sonos";
+    maintainers = with lib.maintainers; [ j10ccc ];
+    platforms = lib.platforms.unix;
+  };
+})
