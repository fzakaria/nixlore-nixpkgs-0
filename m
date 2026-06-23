From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] deterministic-uname: add setup hook
Date: Tue, 23 Jun 2026 11:46:09 +0000
Message-ID: <534560.patch.36559eb1b965@nixpkgs.nixlore.dev>
In-Reply-To: <534560@nixpkgs.nixlore.dev>
References: <534560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534560/commits/36559eb1b96510b7225d59ae0870be654058e2e5
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several packages were adding deterministic-uname to `nativeBuildInputs`,
but that is insufficient for its use. Add a setup hook to make its use
more obvious
---
 pkgs/by-name/de/deterministic-uname/package.nix   | 3 +++
 pkgs/by-name/de/deterministic-uname/setup-hook.sh | 8 ++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/de/deterministic-uname/setup-hook.sh

diff --git a/pkgs/by-name/de/deterministic-uname/package.nix b/pkgs/by-name/de/deterministic-uname/package.nix
index 771803f6b9b5..f83c4ef9c0d5 100644
--- a/pkgs/by-name/de/deterministic-uname/package.nix
+++ b/pkgs/by-name/de/deterministic-uname/package.nix
@@ -46,6 +46,9 @@ replaceVarsWith {
     modDirVersion = if modDirVersion != "" then modDirVersion else "unknown";
   };
 
+  # coreutils uname is in initialPath, so ordinarily appears in PATH before packages in nativeBuildInputs.
+  setupHook = ./setup-hook.sh;
+
   meta = {
     description = "Print certain system information (hardcoded with lib/system values)";
     mainProgram = "uname";
diff --git a/pkgs/by-name/de/deterministic-uname/setup-hook.sh b/pkgs/by-name/de/deterministic-uname/setup-hook.sh
new file mode 100644
index 000000000000..c66623749a73
--- /dev/null
+++ b/pkgs/by-name/de/deterministic-uname/setup-hook.sh
@@ -0,0 +1,8 @@
+# PATH is overwritten after package setup hooks are run,
+# so the variable change needs to be delayed until a phase.
+# An entry in prePhases is the earliest possible, useful
+# in case an unpack or patch hook attempts to run uname.
+unamePreHook() {
+  export PATH="@out@/bin:$PATH"
+}
+appendToVar prePhases unamePreHook
