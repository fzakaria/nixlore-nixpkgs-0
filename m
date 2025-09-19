From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsl2-ssh-agent: init at 0.9.6
Date: Fri, 19 Sep 2025 18:17:07 +0000
Message-ID: <444409.patch.db30e414690c@nixpkgs.nixlore.dev>
In-Reply-To: <444409@nixpkgs.nixlore.dev>
References: <444409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444409/commits/db30e414690c1b033990cd0ca10097674ba1603f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsl2-ssh-agent/package.nix | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ws/wsl2-ssh-agent/package.nix

diff --git a/pkgs/by-name/ws/wsl2-ssh-agent/package.nix b/pkgs/by-name/ws/wsl2-ssh-agent/package.nix
new file mode 100644
index 000000000000..9814b2a4c651
--- /dev/null
+++ b/pkgs/by-name/ws/wsl2-ssh-agent/package.nix
@@ -0,0 +1,35 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "wsl2-ssh-agent";
+  version = "0.9.6";
+
+  src = fetchFromGitHub {
+    owner = "mame";
+    repo = "wsl2-ssh-agent";
+    tag = "v${version}";
+    hash = "sha256-oFlp6EIh32tuqBuLlSjURpl85bzw1HymJplXoGJAM8k=";
+  };
+
+  vendorHash = "sha256-YnqpP+JkbdkCtmuhqHnKqRfKogl+tGdCG11uIbyHtlI=";
+
+  # Need to disable some tests that require Windows to pass
+  checkFlags = [ "-skip=^Test(RepeaterNormal|ServerNormal|ServerMultipleAccess|ServerRestart)$" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Bridge from WSL2 ssh client to Windows ssh-agent.exe service";
+    homepage = "https://github.com/mame/wsl2-ssh-agent";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "wsl2-ssh-agent";
+    maintainers = with lib.maintainers; [ eymeric ];
+  };
+}
