From: "Raj" <28287009+raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set `staticUser == true` when `services.ollama.user` is set even if `services.ollama.group` is unset
Date: Thu, 13 Nov 2025 04:06:13 +0000
Message-ID: <461141.patch.0a0891081ffa@nixpkgs.nixlore.dev>
In-Reply-To: <461141@nixpkgs.nixlore.dev>
References: <461141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461141/commits/0a0891081ffaf808267307dcbdd678c807baaa78
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the existing description of the options, I expect setting `services.ollama.user` to set a static user and also automatically set `services.ollama.group` to `config.services.ollama.user` by default.

However, the service currently only sets `staticUser == true` when both `services.ollama.user` and `services.ollama.group` are set, which is confusing.
---
 nixos/modules/services/misc/ollama.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 6c45952b8ce7..fa04ada9c3cd 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -10,7 +10,7 @@ let
   cfg = config.services.ollama;
   ollamaPackage = cfg.package.override { inherit (cfg) acceleration; };
 
-  staticUser = cfg.user != null && cfg.group != null;
+  staticUser = cfg.user != null;
 in
 {
   imports = [
