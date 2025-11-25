From: "AlexeyMatskevich" <AlexeyMatskevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove deprecated options
Date: Tue, 25 Nov 2025 15:44:37 +0000
Message-ID: <454351.c3576312559@nixpkgs.nixlore.dev>
In-Reply-To: <454351@nixpkgs.nixlore.dev>
References: <454351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454351#issuecomment-3576312559
X-GitHub-Login: AlexeyMatskevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `nativeMessagingHosts` exist?
```sh
 error: attribute 'nativeMessagingHosts' missing
       at /nix/store/nd2km8zvhlm3aza36azcfwvavzi46pqr-source/nixos/modules/programs/firefox.nix:284:32:
          283|           ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
          284|         nativeMessagingHosts = old.nativeMessagingHosts ++ cfg.nativeMessagingHosts.packages;
             |                                ^
          285|         cfg = old.cfg // cfg.wrapperConfig;
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
and `cfg`
```
 error: attribute 'cfg' missing
  at /nix/store/nd2km8zvhlm3aza36azcfwvavzi46pqr-source/nixos/modules/programs/firefox.nix:285:15:
     284|         nativeMessagingHosts = old.nativeMessagingHosts ++ cfg.nativeMessagingHosts.packages;
     285|         cfg = old.cfg // cfg.wrapperConfig;
        |               ^
     286|       }))
```
