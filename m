From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Thu, 04 Jun 2026 09:57:12 +0000
Message-ID: <514575.rc3355094835@nixpkgs.nixlore.dev>
In-Reply-To: <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3355094835
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -366,7 +364,7 @@ It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnp
>  +let
>  +  # Optionally override pnpm to use a custom nodejs version
>  +  # Make sure that the same nodejs version is referenced in nativeBuildInputs
> -+  # pnpm = pnpm_10.override { nodejs = nodejs-slim_22; };
> ++  # pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_22; };

Out of tree packages that are overriding `nodejs` will get an eval error. Do you think we should:
- keep the previous override interface that takes `nodejs` (which will default to `pkgs.nodejs-slim`), or
- go with the current implementation and add an eval warning if someone tries to override nodejs or
- go with the current implementation, it's not a big deal, will cause some people a few minutes to figure out it was changed to `nodejs-slim`
