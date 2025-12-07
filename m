From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Sun, 07 Dec 2025 22:23:13 +0000
Message-ID: <468244.rc2596651598@nixpkgs.nixlore.dev>
In-Reply-To: <468244.r3549653826@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.r3549653826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2596651598
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -33,6 +33,8 @@
>  
>  - Added `dell-bios-fan-control` package and service.
>  
> +- `forgejo-runner` now requires Git. Consider adding it to the services search path via `systemd.services.gitea-runner-${instance}.path = [ pkgs.git ]`.

> Please add a note to the release notes that [12.0.0](https://code.forgejo.org/forgejo/runner/releases/tag/v12.0.0) has a breaking change that requires `git` to be installed on the system as it's no longer inbuilt to the binary.

This is horrific UX. We can and absolutely should do better here. For starters, we could just wrap `forgejo-runner` with `git` (or `gitMinimal`, as that's what `nixos/gitea-actions-runner` defaults to when running in `:host` mode).

Alternatively, which would be even better, officially rename `nixos/gitea-actions-runner` to `nixos/forgejo-runner` and let #458892 take ownership of it. @mweinelt agreed to this idea. I can elaborate on this some other time.

I'll mark this PR as draft until this has been discussed in `#forgejo:nixos.org` on Matrix.
