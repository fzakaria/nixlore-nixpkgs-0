From: "francocalvo" <francocalvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Mon, 27 Oct 2025 20:48:08 +0000
Message-ID: <433058.c3453247246@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3453247246
X-GitHub-Login: francocalvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I echo these problems about the apps issue. It's in readonly mode, so I have to go to the JSON and write to it manually. 
I tried to use the `applications.apps` option but I don't see it working:

```
    services.sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;

      applications = {
        env = {
          PATH = "$(PATH):$(HOME)/.local/bin";
        };

        apps = [

          {
            name = "Steam Deck";
            prep-cmd = [
              {
                do = "swaymsg 'output HEADLESS-1 mode 1280x800@60Hz pos 3840 0 scale 1 enable'";
                undo = "swaymsg 'output HEADLESS-1 disable'";
              }
            ];
            detached = [
              "setsid steam steam://open/bigpicture"
            ];
            image-path = "steam.png";
          }

          {
            name = "Beyond TV";
            prep-cmd = [
              {
                do = "swaymsg 'output HEADLESS-1 mode 3840x2160@60Hz pos 3840 0 scale 1 enable'";
                undo = "swaymsg 'output HEADLESS-1 disable'";
              }
            ];
            detached = [
              "setsid steam steam://open/bigpicture"
            ];
            image-path = "steam.png";
          }
        ];
      };
    };
```
