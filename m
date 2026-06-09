From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: does not work with multiple explicit interfaces
Date: Tue, 09 Jun 2026 11:25:07 +0000
Message-ID: <529889.c4659245775@nixpkgs.nixlore.dev>
In-Reply-To: <529889@nixpkgs.nixlore.dev>
References: <529889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529889#issuecomment-4659245775
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current config has the wrong model. instead of 

```nix
networking.wireless = {
  interfaces = [ ... ]; 
  # config options as siblings
};
```

it should be 

```nix
networking.wireless = {
  interfaces.wlan0 = {
    # configs
  };
  interfaces.wlan1 = {
    # other configs
  };
  # global configs
};
```
