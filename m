From: "Mopigames" <mael1.prego@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlos-host-utils: init at 0.1.3
Date: Fri, 14 Aug 2026 13:45:31 +0000
Message-ID: <552654.patch.86d2d599a92e@nixpkgs.nixlore.dev>
In-Reply-To: <552654@nixpkgs.nixlore.dev>
References: <552654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552654/commits/86d2d599a92e46b5c88604aa14416e02d09ee93c
X-GitHub-Login: MopigamesYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USB passthrough agent for the host PC half of Moonlight OS.

Assisted-by: Claude Code (claude-opus-5)
---
 maintainers/maintainer-list.nix             |  6 +++
 pkgs/by-name/ml/mlos-host-utils/package.nix | 56 +++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ml/mlos-host-utils/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 331e80e39beb..5826b4cad176 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19181,6 +19181,12 @@
     githubId = 75925945;
     name = "Andrew Semeykin";
   };
+  mopigames = {
+    email = "mopigames2.0@gmail.com";
+    github = "MopigamesYT";
+    githubId = 95306417;
+    name = "Margot Prego";
+  };
   moraxyc = {
     name = "Moraxyc Xu";
     email = "i@qaq.li";
diff --git a/pkgs/by-name/ml/mlos-host-utils/package.nix b/pkgs/by-name/ml/mlos-host-utils/package.nix
new file mode 100644
index 000000000000..3ae34eeba1c1
--- /dev/null
+++ b/pkgs/by-name/ml/mlos-host-utils/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mlos-host-utils";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "MopigamesYT";
+    repo = "moonlight-os";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TZDaNAV+v7reKiBllkbESQ1/n1ItGKFDNGMUcuNcXcM=";
+  };
+
+  __structuredAttrs = true;
+
+  # The agent is one directory of a repository that is otherwise an ISO
+  # build, so the Go module is not at the root.
+  modRoot = "host-utils";
+
+  # Standard library only -- there is no go.sum and nothing to vendor.
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "USB passthrough agent for the PC you stream from with Moonlight OS";
+    longDescription = ''
+      The host PC half of USB passthrough for Moonlight OS. Moonlight OS says
+      which USB devices are plugged into the thin client; this agent attaches
+      them to the machine the game is actually running on, over USB/IP.
+
+      Note that `mlos-host-utils install` is meant for imperative distributions:
+      it installs a usbip package with the system package manager and writes a
+      unit into /etc/systemd/system, neither of which survives a rebuild. On
+      NixOS, run the agent from a systemd service of your own, or use the
+      services.mlos-host-utils module the upstream flake provides.
+    '';
+    homepage = "https://github.com/MopigamesYT/moonlight-os";
+    changelog = "https://github.com/MopigamesYT/moonlight-os/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    mainProgram = "mlos-host-utils";
+    maintainers = with lib.maintainers; [ mopigames ];
+    platforms = lib.platforms.linux;
+  };
+})
