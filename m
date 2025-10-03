From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprsplit`
Date: Fri, 03 Oct 2025 03:57:58 +0000
Message-ID: <427149.c3364164541@nixpkgs.nixlore.dev>
In-Reply-To: <427149@nixpkgs.nixlore.dev>
References: <427149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427149#issuecomment-3364164541
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this issue will keep occurring repeatedly.  
Even though the plugin author regularly updates to match the latest `hyprland` release,  
for the installation to proceed from cache or even for the build stage to proceed normally, `hyprsplit` must match the `hyprland` version.  
Until the versions match, the only solution is to override the inputs for the package in `nixpkgs`.  
For example, currently for version `"0.51.1"`:

```nix
  wayland.windowManager.hyprland = {
    # snip ...
    plugins = [
      (pkgs.hyprlandPlugins.hyprsplit.overrideAttrs {
        version = "0.51.1";
        src = pkgs.fetchFromGitHub {
        owner = "shezdy";
        repo = "hyprsplit";
        tag = "v0.51.1";
        hash = "sha256-7cnfq7fXgJHkmHyvRwx8UsUdUwUEN4A1vUGgsSb4SmI=";
        };
      })
      pkgs.hyprlandPlugins.hyprexpo
    ];
    # snip ...
  };
```
