From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:13:29 +0000
Message-ID: <487045.c3866896824@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3866896824
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I cleaned up `steam-millennium`, merged the x64 and x32 packages with the help of `multiStdenv`, and also moved the bootstrap library symlinking logic into `millennium` itself.
However in my testing there is still the issue with `extraCompatPackages` not being loaded. I couldn't figure out what exactly was causing it, this is the config I used
```nix
    programs.steam = {
      enable = true;
      package = pkgs.steam-millennium;

      protontricks.enable = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      remotePlay.openFirewall = true;
      
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };
```
