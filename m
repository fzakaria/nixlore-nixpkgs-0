From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-adobe-{100dpi,75dpi,utopia-{100dpi,75dpi,type1}}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Thu, 28 Aug 2025 12:58:57 +0000
Message-ID: <437110.rc2307341466@nixpkgs.nixlore.dev>
In-Reply-To: <437110.rc2304523792@nixpkgs.nixlore.dev>
References: <437110@nixpkgs.nixlore.dev> <437110.rc2304523792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437110#discussion_r2307341466
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -64,6 +64,11 @@ lib.mapAttrs mkLicense (
>        free = false;
>      };
>  
> +    adobeUtopia = {
> +      fullName = "Adobe Utopia Font License";
> +      spdxId = "Adobe-Utopia";
> +    };

I believe it is fine. I expect Debian is also happy with it?

Quite a few of these historical permissive boilerplates have language like this that would be rejected as excessively sloppy drafting for a new licence but have widely accepted historical intent. In this case:

> Permission to use, reproduce, display and distribute the listed typefaces is hereby granted, provided that the Adobe Copyright notice appears in all whole and partial copies of the software and that the following trademark symbol and attribution appear in all unmodified copies of the software:

The argument is that "use, reproduce, ... and distribute" includes implicit permission to modify, as made obvious by the fact that different requirements are given for "all whole and partial copies" and "all unmodified copies" - i.e., there can be a "whole or partial copy" that is not an "unmodified copy", and the fact that different wording is used for "whole" and "unmodified" implies the expectation that they are expecting "modified copies" that are not just "partial copies".

Also, if we think about what they are trying to achieve with this wording, it's clear that they want to protect their copyright and have it noted in all distributions, and wish for their trademark to be noted on unmodified copies, but do not want their trademarked brand to be diluted by modified fonts. There's also no reason they'd want their trademark omitted from partial verbatim copies. Therefore they do expect that people will be allowed to modify it; it's a Firefox vs. Iceweasel kind of thing.

(Slight nit: I am interpreting this as giving an implied trademark licence for unmodified copies but not for modified ones, but you could argue about whether perhaps there is a blanket trademark licence for derivative works but only unmodified works oblige you to take advantage of it to receive a copyright licence. I would err on the side of presumed intent and be careful about any derivative work that modifies the design of the font without changing the name.)

I am not a FOSS licensing lawyer, but I predict that a good one would tell you to never word your own licence like this but that the meaning of this one is clear. I suppose Red Hat's agrees.
