From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/starship: skip one program invocation on each shell init
Date: Sun, 15 Feb 2026 16:07:18 +0000
Message-ID: <490728.patch.696ede1b432f@nixpkgs.nixlore.dev>
In-Reply-To: <490728@nixpkgs.nixlore.dev>
References: <490728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490728/commits/696ede1b432f77abf54f9c1a79663a3e5cc58cb7
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code that is being evaled without the `--print-full-init` flag is
this:

```
eval -- "$(/nix/store/...-starship-1.24.2/bin/starship init bash --print-full-init)"
```

We can skip one program invocation and directly call `starship init
bash --print-full-init`.

This is a replication of my other PR in home-manager:

- https://github.com/nix-community/home-manager/pull/2862
---
 nixos/modules/programs/starship.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index a8941ce7a18f..1a10b0a8780f 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -118,7 +118,7 @@ in
         if [[ ! -f "$HOME/.config/starship.toml" ]]; then
           export STARSHIP_CONFIG=${settingsFile}
         fi
-        eval "$(${cfg.package}/bin/starship init bash)"
+        eval "$(${cfg.package}/bin/starship init bash --print-full-init)"
       fi
     '';
 
