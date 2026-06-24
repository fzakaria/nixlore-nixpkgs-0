From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: make `allowBroken` actully allow everything marked as broken
Date: Wed, 24 Jun 2026 10:59:42 +0000
Message-ID: <534854.rc3466534118@nixpkgs.nixlore.dev>
In-Reply-To: <534854.patch.6aad55b3778d@nixpkgs.nixlore.dev>
References: <534854@nixpkgs.nixlore.dev> <534854.patch.6aad55b3778d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534854#discussion_r3466534118
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -512,10 +512,10 @@ in
>      # Put the default value for matchers in here (as in, not as an *actual* mkDefault default value),
>      # to force it being merged with any custom values instead of being overridden.
>      problems.matchers = [
> -      {
> +      (lib.mkIf (!config.allowBroken) {
>          kind = "broken";
>          handler = "error";

It's also a question whether we should do
```suggestion
        handler = if (config.allowBroken ...) then "warn" else "error";
```
or
```suggestion
        handler = if (config.allowBroken ...) then "ignore" else "error";
```
Traditionally at least it was `ignore`, but I'd argue we should make it a `warn`, because `allowBroken` is such a heavy-handed toggle, while users now also have the option to individually set `problems.handlers.<somePackage>.broken = "ignore"`.
