From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homer: fix escape docstring
Date: Thu, 31 Jul 2025 20:45:01 +0000
Message-ID: <429908.c3141286239@nixpkgs.nixlore.dev>
In-Reply-To: <429908@nixpkgs.nixlore.dev>
References: <429908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429908#issuecomment-3141286239
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing with Homer, but couldn't get it to load an image if configured in nix with `logo = "${./foobar.svg}"`. I use nginx as proxy which gets this log entry once I view my Homer website: `"GET /nix/store/l6xh20a1qakwyi0p0gd8rczi2pnnmdyg-foobar.svg HTTP/2.0" 200`. So the file gets added to the nix store and downloaded by the browser with HTTP status code 200 - but somehow still not displayed.

When I change the config to `logo = "https://example.com/foobar.svg"` (link to online resource), it works.

As in the official Homer documentation assets are always located in the assets subfolder (e.g. `logo: "assets/tools/sample.png"`), I gave this a try and it worked - the image is displayed in Homer:

`logo = "assets/foobar.svg";` together with

```nix
  services.nginx = {
    virtualHosts."my-homer.example.com" = {
      locations."= /assets/foobar.svg" = {
        alias = "${./foobar.svg}";
      };
    };
  };
```



**So in summary:** Are you sure that the way it is documented in the nixpkgs module is still correct (`icon = "${./icon.png}";`)? Maybe I missed just something here.
