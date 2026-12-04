From: "Bram Buijs" <140517853+brambuijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: honour per-client ui.enable
Date: Fri, 04 Dec 2026 15:37:33 +0000
Message-ID: <597545.patch.b52182fea405@nixpkgs.nixlore.dev>
In-Reply-To: <597545@nixpkgs.nixlore.dev>
References: <597545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597545/commits/b52182fea405780dbb4115a8e279f9bc247fbc70
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper derivation inside the client submodule tests `cfg.ui.enable`,
which is the top-level `services.netbird.ui.enable`, so the per-client
option is defined and documented but never read. Setting
`services.netbird.clients.<name>.ui.enable = false` has no effect.

Its default is `nixosConfig.services.netbird.ui.enable`, so reading the
client's own value preserves existing behaviour and makes the option work.

Verified with two clients and the top-level flag on:

  before   aan -> netbird-aan netbird-ui-aan
           uit -> netbird-uit netbird-ui-uit
  after    aan -> netbird-aan netbird-ui-aan
           uit -> netbird-uit

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 nixos/modules/services/networking/netbird.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..4a8f0b702e75 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -328,7 +328,7 @@ in
                         makeWrapper ${lib.getExe cfg.package} "$out/bin/${mkBin "netbird"}" \
                           ${escapeShellArgs makeWrapperArgs}
                       ''
-                      (optionalString cfg.ui.enable ''
+                      (optionalString client.ui.enable ''
                         # netbird-ui doesn't support envvars
                         makeWrapper ${lib.getExe cfg.ui.package} "$out/bin/${mkBin "netbird-ui"}" \
                           --add-flags '--daemon-addr=${client.environment.NB_DAEMON_ADDR}'
