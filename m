From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Thu, 01 Jan 2026 19:00:24 +0000
Message-ID: <475201.rc2656552538@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2656158437@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2656158437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2656552538
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -39,6 +39,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      vendorHash = "sha256-fLL0FAhd8r2igiZZ+wb1gse+vembHS6rzUnKe9LXXmI=";
>    };
>  
> +  composerNoDev = true;

In `buildComposerProject2` yes, these default to `true`, but this hunk is in *firefly-iii*, which is a plain `mkDerivation` calling the composer Bash hooks directly, so it only gets whatever defaults the *hook* applies.

Before this PR the hook treated an unset/empty value as 'enabled' via `${composerNoDev:-1}`, which also made it impossible to disable these flags (even when the Nix-level value was `false`). After switching to a `-n` check, `false/empty` actually disables the flag, so for *firefly-iii* we now set `composerNoDev = true` explicitly to preserve the previous behaviour.
