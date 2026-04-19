From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 17:43:49 +0000
Message-ID: <511413.r4136331562@nixpkgs.nixlore.dev>
In-Reply-To: <511413@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#pullrequestreview-4136331562
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good idea, but the arrangement of options is a bit unclear to me in terms of responsibilities.
I think an RFC 42 freeformType structure here would be ideal:

```nix
{
  options.requiredFeatures = mkOption {
    description = "Builder features that are required for running this test.";
    example = literalExpression ''{
      cuda = true;
      devnet = mkForce false;
    }'';
    type = submodule m;
  };
}
```

where

```nix
let m = {
    config._module.freeformType = attrsOf bool;
    options.devnet = mkOption {
      type = types.bool;
      description = "...";
      defaultText = literalMD ''`true` if both VMs and containers are present.'';
    };
  }
```

and then in `rawDerivationArg` it's just `++ lib.attrNames (lib.filterAttrs (k: v: v) config.requiredFeatures`.
