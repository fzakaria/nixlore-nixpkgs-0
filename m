From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Sat, 06 Jun 2026 08:37:50 +0000
Message-ID: <514575.rc3367002498@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3355094835@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3355094835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3367002498
X-GitHub-Login: aduh95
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

> I've seen a node project that that tried to read package.json during runtime to get its version, hopefully no packages try to use npm at runtime.

It would be quite weird to spawn `npm` to read a `package.json`, but point taken, waiting a bit is the safer option.
