From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muon: add setup hook
Date: Sat, 31 Oct 2026 03:04:03 +0000
Message-ID: <446638.rc4430117205@nixpkgs.nixlore.dev>
In-Reply-To: <446638.patch.ae86918a47e7@nixpkgs.nixlore.dev>
References: <446638@nixpkgs.nixlore.dev> <446638.patch.ae86918a47e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446638#discussion_r4430117205
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/setup-hook.sh b/pkgs/by-name/mu/muon/setup-hook.sh
> @@ -0,0 +1,162 @@
> +# shellcheck shell=bash disable=2193
> +
> +# Gets rid of `build.`-prefixed options in `default_options`.
> +# See https://docs.muon.build/differences.html#native-true
> +muonMesonPatchHook() {
> +  find . \
> +    -name "meson.build" \
> +    -exec sed -i -E "/default_options:\s*\[/,/],/ s/('build\.[^']+'),/# \1 # patched by muonMesonPatchHook/" {} \;

What if the meson file has
```
default_options: 
  [
    ...
```

This makes some assumptions about how its formatted
