From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Thu, 04 Jun 2026 12:23:38 +0000
Message-ID: <514575.rc3355932164@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3355094835@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3355094835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3355932164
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

If there's a way to keep the previous interface without introducing a breaking change, and that allows us to backport to 26.05, I'd say we should do that – but I'm not sure it can be done, maybe it's a lack of imagination from my side, but I don't see how we can detect an override when `callPackage` supplies a default value.
Similarly, adding an eval warning would require detecting an override.

So making it an actual breaking change seems like the only option – though I guess I should add a changelog entry
