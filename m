From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Fri, 24 Apr 2026 20:39:51 +0000
Message-ID: <510423.c4316222332@nixpkgs.nixlore.dev>
In-Reply-To: <510423@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#issuecomment-4316222332
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine to disable darwin platforms for now:
```nix
meta = {
  ...
  badPlatforms = [
    # Error in fail: Unable to find a CC toolchain using toolchain resolution
    lib.systems.inspect.patterns.isDarwin
  ];
};
```
