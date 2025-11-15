From: "mooofin" <mooofin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprlandPlugins.hy3: Will not load on unstable because it has not been built against 0.52.x of Hyprland
Date: Sat, 15 Nov 2025 03:55:38 +0000
Message-ID: <461697.c3535601718@nixpkgs.nixlore.dev>
In-Reply-To: <461697@nixpkgs.nixlore.dev>
References: <461697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461697#issuecomment-3535601718
X-GitHub-Login: mooofin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugin and Hyprland must share the same ABI tldr- must be compiled using the exact same Hyprland version they will run on
  ```
hyprland.url = "github:hyprwm/Hyprland/v0.52.1?submodules=1";
    # where 0.52.1 is the hyprland release version
    # or "github:hyprwm/Hyprland?submodules=1" to follow the development branch

    hy3 = {
      url = "github:outfoxxed/hy3/hl0.51.0"; # where {version} is the hyprland release version
      # or "github:outfoxxed/hy3" to follow the development branch.
      # (you may encounter issues if you dont do the same for hyprland)
      inputs.hyprland.follows = "hyprland";
    };
  };
```
