From: "bentalexanderhaase" <bentalexanderhaase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: installation not wokring anymore due to removed 'webkitgtk_4_0' dependency
Date: Tue, 21 Oct 2025 13:46:37 +0000
Message-ID: <454151.c3426767119@nixpkgs.nixlore.dev>
In-Reply-To: <454151@nixpkgs.nixlore.dev>
References: <454151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454151#issuecomment-3426767119
X-GitHub-Login: bentalexanderhaase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else needs a workaround.

**⚠️ Disclaimer: This may introduce serious security risks.**
Use at your own discretion and only if you understand the implications.

In your `/etc/nixos/configuration.nix`, add the following snippet:

```nix
# Overlay citrix-workspace with the last known working release from nixpkgs-unstable
  let
    pkgs = import (builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/29b6e7097f50955f49a81d2665fb21c94c43df19.tar.gz";
      sha256 = "0zrkfxj130gbgixgk8yaxk5d9s5ppj667x38n4vys4zxw5r60bjz";
    }) {
      config = {
        allowUnfree = true;
        allowInsecure = true;
        permittedInsecurePackages = [
          "libsoup-2.74.3"
        ];
      };
    };

    citrix_workspace_overlay = pkgs.citrix_workspace;
  in
```

```nix
# Then, add this to your package installation list:
#...
citrix_workspace_overlay
#...
```

Run: `nixos-rebuild switch`
