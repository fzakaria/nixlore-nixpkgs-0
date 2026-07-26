From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sun, 26 Jul 2026 04:31:05 +0000
Message-ID: <544831.c5082031776@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5082031776
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also believe you can chain overrides by doing something like this, although it's definitely not the most elegant:

```
discord' = discord.override (prev: {
  let
    prevUnwrapped = if prev.unwrapped != null then prev.unwrapped else pkgs.discord.unwrapped;
  in
    unwrapped = prevUnwrapped.overrideAttrs { ... };
})
```

(Where this should work regardless of if `discord` in this case is `pkgs.discord` or an overridden version)

Either way, I think I'm likely to lean towards whatever solution you prefer here, as it's not something I have particularly strong feelings on.
