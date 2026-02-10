From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Tue, 10 Feb 2026 18:19:08 +0000
Message-ID: <488867.c3879921985@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3879921985
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be problems if the second module does something like this:

```
  programs.fish.completionPackages = config.environment.systemPackages ++ [ pkgs.hello ];
```

As now you've added `systemPackages` twice.

Anyway, I don't really have any actual objections for adding a second option, so I'll just go for that.
