From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 00:13:00 +0000
Message-ID: <552103.c7265069632@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7265069632
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also setting this up on a server. Almost done and no issues so far, except an API key I've created for admin via stalwart-cli keeps disappearing after `nixos-rebuild switch` but I suspect that's user error, learning lots...

Are you referring to the enterprise API key?
If you're using the `provision` module, give this approach a try:

```Nix
services.stalwart =
let
  variant = type: value: { "@type" = type; } // value;
in {
  enable = true;
  # …
  credentials = {
    "enterprise.apikey" = "/etc/credstore/stalwart.enterprise.apikey";
    "enterprise.licensekey" = "/etc/credstore/stalwart.enterprise.licensekey";
  };
  # …
  provision = {
    enable = true;
    enterprise = true;
    singletons = {
      Enterprise = {
        apiKey = variant "File" {
          filePath = "/run/credentials/stalwart.service/enterprise.apikey";
        };
        licenseKey = variant "File" {
          filePath = "/run/credentials/stalwart.service/enterprise.licensekey";
        };
      };
      # …
    };
  };
};
```
