From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reframe: add to module-list.nix, switch to freeformType
Date: Fri, 30 Oct 2026 00:16:53 +0000
Message-ID: <521128.c6511674916@nixpkgs.nixlore.dev>
In-Reply-To: <521128@nixpkgs.nixlore.dev>
References: <521128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521128#issuecomment-6511674916
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bitbloxhub Can you share a valid sample configuration? When using the example from what your agent wrote, I cannot get it to work. I just get evaluation failure. For example:

```
  services.reframe = {
    enable = true;
    configs = {
      main = {
        reframe = {
          card = "card0";
          connector = "eDP-1";
          rotation = 0;
          desktop-width = 1920;
          desktop-height = 1080;
          monitor-x = 0;
          monitor-y = 0;
          default-width = 1920;
          default-height = 1080;
          resize = true;
          cursor = true;
          wakeup = true;
          damage = "cpu";
          fps = 30;
        };
        vnc = {
          ip = "0.0.0.0";
          port = 5933;
          password = "password";
          type = "libvncserver";
        };
      };
    };
  };
```

Results in

```
       … while evaluating the option `environment.etc."reframe/main.conf".source':

       … while evaluating definitions from `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source/nixos/modules/services/networking/reframe.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `services.reframe.configs.main.reframe' is not of type `INI atom (null, bool, int, float or string)'. TypeError: The option `services.reframe.configs.main.reframe` is neither a value of type `boolean or signed integer or floating point number` nor `string`, Definition values:
       - In `/nix/store/2mwmx03ywxm189hsn0hfzjmcm8a1rs9h-source/hosts/impossible/configuration.nix':
           {
             card = "card0";
             connector = "eDP-1";
             cursor = true;
             damage = "cpu";
```
