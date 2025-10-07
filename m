From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 15:31:21 +0000
Message-ID: <432957.rc2411052526@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410523501@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410523501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2411052526
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +
> +-   `checkCollisionContents` (default: `true`):
> +    If there is a collision,
> +    check whether the contents and permissions match;
> +    and only if not, throw a collision error.
> +
> +-   `manifest` (default: `""`):
> +    The manifest file (if any).

Update:

I was wrong. The Perl builder says it's a file named `manifest` placed right under the result directory.

`git blame` traces it all the way back to the ancient commit 153d4e65a1c4ed37877c4db982727d89df15ea82, where `buildenv/default.nix` and `buildenv/builder.pl` was added.
