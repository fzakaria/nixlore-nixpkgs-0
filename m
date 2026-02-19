From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Thu, 19 Feb 2026 04:04:02 +0000
Message-ID: <470709.c3924569339@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3924569339
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  jsonschema = prev.jsonschema.overrideAttrs (_: oldAttrs: {
    ldflags = oldAttrs.ldflags ++ [ "-extldflags=-static" ];
    env = oldAttrs.env // { GOWORK = "off"; CGO_ENABLED = 0; };
  });
```
