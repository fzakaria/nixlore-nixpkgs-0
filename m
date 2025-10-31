From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.6.0 -> 1.11.0
Date: Fri, 31 Oct 2025 04:46:37 +0000
Message-ID: <451624.c3471325958@nixpkgs.nixlore.dev>
In-Reply-To: <451624@nixpkgs.nixlore.dev>
References: <451624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451624#issuecomment-3471325958
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gotcha, I think the maintainers/committers must be really busy getting the Nov release ready. You might already know this, but if not, here's how you can use your work locally now.

```
environment.systemPackages = with pkgs; [
  goose-cli.overrideAttrs (oldAddrs: rec {
    version = "...";                                  
    name = "${oldAttrs.pname}-${version}";
    src = oldAttrs.src.override {
      tag = "v${version}";
      hash = "...";
    };
 
    cargoDeps = rustPlatform.fetchCargoVendor {
      inherit src name;
      hash = "...";
    };
 
    checkFlags = (oldAttrs.checkFlags or []) ++ [
      ...
    ]; 
  })                                                  
];                                                    
```
