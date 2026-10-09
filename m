From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: build error due to hash mismatch
Date: Fri, 09 Oct 2026 15:01:46 +0000
Message-ID: <571789.c6083514215@nixpkgs.nixlore.dev>
In-Reply-To: <571789@nixpkgs.nixlore.dev>
References: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6083514215
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6\. So Authelia shouldn't be the only one affected by this change, right?

From what I gathered, it should not be specific to authelia.

Looking at the nixpkgs-review runs in the pnpm update PR, it also checked the `umami` and `zulip` packages. But when I try to build them, I do not get an error.
-> Maybe there are some platform-dependent specificities about the dependencies that `authelia` uses that are not present in both of these packages?

> After unpacking the respective pnpm-store.tar.zst files, the new version shows a strict reduction in files. No additions, no changes (except to the index file).
> 
> So maybe it's just in some pnpm behavior change after all? The authelia web app still builds ..

The hash is different between the x86_64 and aarch64 platforms, so maybe pnpm does not download unused platform-specific dependencies? (but `fetchPnpmDeps` already sets `pnpm_config_side_effects_cache=false` to avoid that...)
