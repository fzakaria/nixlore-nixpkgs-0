From: "sebastianpetrovski" <hello@sebastianpetrovski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/litellm: make UI state path writable before startup
Date: Thu, 05 Mar 2026 23:17:04 +0000
Message-ID: <497015.patch.f68e82e6b4ef@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015/commits/f68e82e6b4ef4e87bd935d873f3f992dbdf5d80d
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure `${cfg.stateDir}/ui` is writable at service start so LiteLLM can
restructure extensionless UI routes even when copied assets carry read-only
mode bits.

🤖 Generated with [eca](https://eca.dev)

Co-Authored-By: eca <noreply@eca.dev>
---
 nixos/modules/services/misc/litellm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 4dee38e81735..4df60f4bf28b 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -151,6 +151,9 @@ in
           configFile = settingsFormat.generate "config.yaml" cfg.settings;
         in
         {
+          ExecStartPre = [
+            "${pkgs.runtimeShell} -euc 'mkdir -p ${cfg.stateDir}/ui; chmod -R u+rwX ${cfg.stateDir}/ui'"
+          ];
           ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
           EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
           WorkingDirectory = cfg.stateDir;
