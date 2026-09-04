From: "Vaider7" <Vaider7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Fri, 04 Sep 2026 04:00:34 +0000
Message-ID: <474746.c5535458010@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-5535458010
X-GitHub-Login: Vaider7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, don't laugh on me, but here's the fix:
```nix
    amnezia-vpn = prev.amnezia-vpn.overrideAttrs (oldAttrs: {
      preConfigure =
        (oldAttrs.preConfigure or "")
        + ''
          export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
          export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
        '';
    });
```
