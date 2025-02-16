From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sun, 16 Feb 2025 19:38:25 +0000
Message-ID: <341215.c2661584514@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2661584514
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/93f8dd69-c6d3-449f-b091-522b60dcea54)

Qubes in [nixos-qubes](https://github.com/CertainLach/nixos-qubes) repo is working.

Quick-start guide:
```nix
# Add flake input
    nixos-qubes = {
      url = "github:CertainLach/nixos-qubes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
# Add nixos module
    modules = [
                inputs.nixos-qubes.nixosModules.default
    ];
# Enable qubes
  virtualisation.qubes = {
    dom0.enable = true;

    # Current qubes module implementation is not as secure as QubesOS, this option is mandatory to clarify that.
    secure = false;
    
    # Insert your primary username here, qubes is single-user system. Only this user will be able to use qubes utilities.
    user = USERNAME;

    # All those options are opt-outs, I.e only keep options here that you want to be active
    # Configuration I provide here is supposed to keep your system running as-is for now, 
    # I.e you will have USB, internet access, and qubes module will not mess with your system configuration too much.
    optOutRecommendedConfiguration = [ 
      "disable-smt" # Do not disable SMT
      "hostname-dom0" # Use current machine hostname, do not reset it to dom0
      "dom0-restricted-usb" # Do not block USB devices in dom0
      "dedicated-sys-usb" # Allow USB devices in dom0
      "dedicated-sys-net" # Allow networking in dom0
    ];
  };
```
