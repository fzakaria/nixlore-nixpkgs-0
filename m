From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Declared folders aren't added
Date: Thu, 24 Jul 2025 18:33:21 +0000
Message-ID: <427756.c3114448590@nixpkgs.nixlore.dev>
In-Reply-To: <427756@nixpkgs.nixlore.dev>
References: <427756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427756#issuecomment-3114448590
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have found the problem. Can you try to suround `10` in quotes, so it becomes like this:
```nix
"s21/photoroom" = {
  path = "${homeDir}/syncthing/s21/photoroom";
  devices = ["s21"];
  id = "s21-photoroom";
  versioning = {
    type = "simple";
    params.keep = "10"; # quotes here
  };
```
