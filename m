From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Fri, 19 Sep 2025 13:26:53 +0000
Message-ID: <440943.c3312201882@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3312201882
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, let me clarify: I thought @hsjobeki was talking about value merging. In that case, my response was that I’d be shocked if anyone was relying on something like this to work:

```nix
{
  some.option.that.takes.an.ip = "1.1.1.1";
}

{
  some.option.that.takes.an.ip = "1.1.1.2";
}
```

Obviously, it would only make sense for this to merge if the types were equal, which `types.str` does.
