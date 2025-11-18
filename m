From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.45 -> 1.0.78
Date: Tue, 18 Nov 2025 22:10:43 +0000
Message-ID: <462588.c3549636643@nixpkgs.nixlore.dev>
In-Reply-To: <462588@nixpkgs.nixlore.dev>
References: <462588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462588#issuecomment-3549636643
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this PR ready to go then? I am not sure to understand whether it breaks darwin or not.
>
> This PR doesn't break darwin. The update to bun v1.3.2 does. I did try various things in the PR mentioned above, without success. For now I opened a bug report (also mentioned above) but didn't get a reply yet (understandable since the issue is very specific). So, I would merge this PR.
>
> However, I'm unsure how to adress the issue with darwin. I don't think rolling back to bun v1.3.1 is a good solution. Should we mark darwin as broken for now, until I figured out a fix? Or should we resolve to binary installs for darwin?

I would simply add
```nix
meta = {
  ...
  badPlatforms = [
    # <INSERT REASON>
    lib.systems.inspect.patterns.isDarwin
  ];
};
```
