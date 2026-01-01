From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: actual-server 25.12.0: service fails to start
Date: Thu, 01 Jan 2026 15:24:29 +0000
Message-ID: <475898.c3703823192@nixpkgs.nixlore.dev>
In-Reply-To: <475898@nixpkgs.nixlore.dev>
References: <475898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475898#issuecomment-3703823192
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oddlama I'm pretty sure it would :). I'm not in a position where I can easily test out that exact commit, but the following (equivalent) external override works fine:

```nix
  actual-server.override {
    yarn-berry_4 = (yarn-berry_4.override { nodejs = nodejs_22; }).overrideAttrs (old: {
      passthru = old.passthru // {
        yarnBerryConfigHook = old.passthru.yarnBerryConfigHook.override { nodejs = nodejs_22; };
      };
    });
  }
```
