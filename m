From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 15:44:21 +0000
Message-ID: <492722.rc3305015947@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297093994@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297093994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305015947
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -23,6 +23,8 @@
>    no longer sets `programs.pqos-wrapper.enable = true`
>    as the corresponding module has been deleted.
>  
> +- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing `options.services.guix.substituters.urls.default` is no longer necessary.

original setup (will only explain on URLs for short):
- `["https://ci.guix.gnu.org" "https://bordeaux.guix.gnu.org"]` are set in `default` field, making them of priority 1500
- user-defined values are of priority 100 and will override `default`s
- to use both together, one must access `options...default`:
```nix
{
  services.guix.substituters.urls =
    options.services.guix.substituters.urls.default
    ++ ["https://some.other.guix.repo.org"];
}
# => ["https://ci.guix.gnu.org" "https://bordeaux.guix.gnu.org" "https://some.other.guix.repo.org"]
```

my change:
- `["https://ci.guix.gnu.org" "https://bordeaux.guix.gnu.org"]` are set in `config` section of the module instead of within the option declaration, making them of priority 100
- user-defined values will merge with these instead of overriding
- no `options...default` shenanigans will be necessary
```nix
{
  services.guix.substituters.urls = ["https://some.other.guix.repo.org"];
}
# => ["https://ci.guix.gnu.org" "https://bordeaux.guix.gnu.org" "https://some.other.guix.repo.org"]
# or it'll be prepended, idk, could be adjusted with `lib.mkOrder`
```
