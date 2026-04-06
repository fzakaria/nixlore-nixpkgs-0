From: "Alexander Ivanov" <saiv46.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make cloudflare-warp service less chatty
Date: Mon, 06 Apr 2026 16:17:27 +0000
Message-ID: <507309.patch.7c8178b2751a@nixpkgs.nixlore.dev>
In-Reply-To: <507309@nixpkgs.nixlore.dev>
References: <507309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507309/commits/7c8178b2751a7214e5e14f9df9b87b99c4ff719c
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-warp.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
index 9cd946903adc..a9dd36a31a2b 100644
--- a/nixos/modules/services/networking/cloudflare-warp.nix
+++ b/nixos/modules/services/networking/cloudflare-warp.nix
@@ -80,6 +80,9 @@ in
           Environment = [ "RUST_BACKTRACE=full" ];
           WorkingDirectory = cfg.rootDir;
 
+          # This service is particularly chatty, even at "info" level
+          LogLevelMax = "warning";
+
           # See the systemd.exec docs for the canonicalized paths, the service
           # makes use of them for logging, and account state info tracking.
           # https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
