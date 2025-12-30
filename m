From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 30 Dec 2025 12:21:22 +0000
Message-ID: <427528.c3699188406@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3699188406
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Nix
let
  secretPath = "wpa_supplicant/wireless.secret";
in
{
  users.users.nixos.extraGroups = ["wpa_supplicant"];

  environment.etc."${secretPath}" = {
    enable = true;
    user = "wpa_supplicant";
    group = "wpa_supplicant";
    mode = "0440";
    source = config.sops.secrets."wireless".path;
  };

  networking.wireless = {
    enable = true;
    fallbackToWPA2 = false;
    secretsFile = "/etc/${secretPath}";
    networks = ...;
    userControlled = true;
    extraConfig = ''
      p2p_disabled=1
    '';
  };
}
```

The code works as expected when using `wpa_cli`, but running `wpa_gui` results in the error `Could not get status from wpa_supplicant`. Any ideas or pointers would be appreciated. 

@rnhmjoj
