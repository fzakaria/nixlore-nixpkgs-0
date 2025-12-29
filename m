From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] bun.fetchDeps: disable scripts in the fetcher
Date: Mon, 29 Dec 2025 05:08:21 +0000
Message-ID: <474966.patch.5c90ac310a99@nixpkgs.nixlore.dev>
In-Reply-To: <474966@nixpkgs.nixlore.dev>
References: <474966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474966/commits/5c90ac310a99f115f60a7c4fecdc4802452c05b4
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/hooks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
index 1f4f17ac6ce5..c90c786f3184 100644
--- a/pkgs/by-name/bu/bun/hooks/default.nix
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -67,6 +67,7 @@
                   ${lib.escapeShellArgs (lib.map (os: "--os=${os}") os)} \
                   ${lib.escapeShellArgs (lib.map (cpu: "--cpu=${cpu}") cpu)} \
                   ${lib.escapeShellArgs installFlags} \
+                  --ignore-scripts \
                   --frozen-lockfile
 
               runHook postInstall
