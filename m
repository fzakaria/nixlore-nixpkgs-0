From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Fri, 05 Jun 2026 18:30:23 +0000
Message-ID: <514575.rc3364623207@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3355094835@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3355094835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3364623207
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

Yes I think we can backport it, but I'd suggest waiting a few days with the backport just in case this causes runtime issues for some packages.
I've seen a node project that that tried to read package.json during runtime to get its version, hopefully no packages try to use npm at runtime.
