From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:37:35 +0000
Message-ID: <583596.rc4526920595@nixpkgs.nixlore.dev>
In-Reply-To: <583596.rc4526610152@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.rc4526610152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526920595
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -1,92 +1,127 @@
> -{ runTest }:
> +{ runTest, pkgsLinux }:

Alternatively, make `commonService` a function and it will work regardless:

```nix
  commonService = { pkgs, ... }: {
    imports = [ ./common/x11.nix ];
    services.xserver.enable = true;
    services.galene = {
      enable = true;
      insecure = true;
      httpPort = galenePort;
      groupsDir = galeneTestGroupsDir;
    };
    environment.systemPackages = [
      (pkgs.firefox.override {
        extraPrefs = ''
          defaultPref("media.peerconnection.ice.obfuscate_host_addresses", false);
        '';
      })
    ];
  };
```
