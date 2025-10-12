From: "Arif Er" <arifer612@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etebase-server: refactor hardcoded host to available user option
Date: Sun, 12 Oct 2025 18:38:44 +0000
Message-ID: <451427.patch.c198ad09c9cf@nixpkgs.nixlore.dev>
In-Reply-To: <451427@nixpkgs.nixlore.dev>
References: <451427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451427/commits/c198ad09c9cfdecb832a0ec1def1ec205bc0b052
X-GitHub-Login: arifer612
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit refactors the hardcoded uvicorn host from 0.0.0.0 to the already
present user option, which defaults to 0.0.0.0.

This exists as the status quo does not respect the user's declared host to run
uvicorn on, i.e., `services.etebase-server.settings.allowed_hosts.allowed_host1'.
This user option is the "main host" address that the app should be accessible
from. However, the fact that uvicorn is started on 0.0.0.0 means that the app
will still remain accessible from all the other host addresses that the main
host may have; this may lead to an unexpected security issue.

One such example is the intention to host the app only on the local machine,
i.e., to set the user option to `localhost', and not have it accessible via the
machine's IP address, e.g., 192.168.1.10:8001. However, the app would still be
accessible at 192.168.1.10:8001, which goes against what the user intended in
the first place.
---
 nixos/modules/services/misc/etebase-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
index ecd620cff6cc..68a3163f5762 100644
--- a/nixos/modules/services/misc/etebase-server.nix
+++ b/nixos/modules/services/misc/etebase-server.nix
@@ -224,7 +224,7 @@ in
             if cfg.unixSocket != null then
               "--uds ${cfg.unixSocket}"
             else
-              "--host 0.0.0.0 --port ${toString cfg.port}";
+              "--host ${cfg.settings.allowed_hosts.allowed_host1} --port ${toString cfg.port}";
         in
         ''
           ${python.pkgs.uvicorn}/bin/uvicorn ${networking} \
