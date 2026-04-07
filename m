From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Tue, 07 Apr 2026 17:18:54 +0000
Message-ID: <505505.c4200921758@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4200921758
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering would it make sense to put `quiet` and `emoji` in something like `logging` structure? So it would be like
```
    logging = {
        quiet = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Whether to reduce logging output.";
        };
        emoji = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Whether to use emojis in logging output.";
        };
    };
```
Right now it seems a bit cluttered as of my taste.
Also @favonia since you're practically overhauling this module (thanks for that btw), I remember someone in the past was asking me about `shoutrrr` option in regards to a fact that it can contain secrets (tokens and stuff), is there any way to pass this configuration via file or smth like that so that we would have a way to securely pass these values?
