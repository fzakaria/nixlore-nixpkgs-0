From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: only throw with aliases enabled
Date: Wed, 23 Jul 2025 06:50:39 +0000
Message-ID: <427243.c3106088455@nixpkgs.nixlore.dev>
In-Reply-To: <427243@nixpkgs.nixlore.dev>
References: <427243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427243#issuecomment-3106088455
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the implementation slightly, but kept the same concept. The diff is now better to review, it exits early with the throw when aliases are enabled, and only overrides `mkDerivation` when `broken` will be set to true. The regular case is left untouched, also for eval.

For example on darwin, but without aliases enabled, this will fail like this:

```
% nix-build -A wine --argstr system aarch64-darwin
[...]
       error: Package ‘apple-sdk-11.3’ in [...]/pkgs/by-name/ap/apple-sdk/package.nix:109 is not available on the requested hostPlatform:
         hostPlatform.config = "i686-apple-darwin"
         package.meta.platforms = [
           "x86_64-darwin"
           "aarch64-darwin"
         ]
         package.meta.badPlatforms = [
           {
             cpu = {
               bits = 32;
             };
           }
         ]
       , refusing to evaluate.
```

And on aarch64-linux, where the `broken` kicks in:

```
       error: Package ‘bootstrap-stage0-glibc-bootstrapFiles’ in [...]/pkgs/stdenv/linux/default.nix:273 is marked as broken, refusing to evaluate.
```

That's alright, I think.
