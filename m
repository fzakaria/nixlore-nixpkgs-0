From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 12 Jul 2026 05:45:28 +0000
Message-ID: <490985.c4950127496@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4950127496
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added some more changes, including but not limited to:
- `cfg.routing.finalSettings` -> `cfg.routing.settingsDrv`
- Improve fetcher docs
- `cfg.localPlugins` -> `cfg.localPluginPackages
- Simplification of `isDefault`
- Slightly clean up `inherit` statements
- Format `nixos/modules/services/web-servers/traefik.nix`

For the second to last commit in this batch I used an LLM (ChatGPT, it didn't show which model) to help identify random issues, but all actual changes were authored by me (for better or worse)

One thing it suggested which might be worth doing - specifically having a `mode` option to reference in assertions, I would leave the actual settings options as is:

> I think
```nix
routing.settings
routing.extraFiles
routing.settingsDrv
routing.file
routing.dir
```
> is becoming a little overloaded.
>
>You effectively have three modes:
>
>1. one generated file
>2. generated directory
>3. external file
>
>I wonder if something like
```nix
routing = {
    mode = "generated" | "directory" | "external";

    settings = ...

    files = ...

    path = ...
}
```
>would make validation much easier than all the mutual exclusion assertions.
