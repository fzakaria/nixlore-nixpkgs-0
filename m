From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:20:50 +0000
Message-ID: <442066.rc2366274444@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.5416614eb4d1@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.5416614eb4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366274444
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-timeline-io/package.nix b/pkgs/by-name/op/open-timeline-io/package.nix
> @@ -0,0 +1,5 @@
> +{
> +  type = "alias";
> +  release = "25.11";
> +  package = "opentimelineio";
> +}

Ah… so the reason for the mandatory `type = "alias";` is that we don’t have a wrapper function here at all.

But this is no good: you can have `fooFull` replaced with `foo.override { withStuff = true; }` and this does happen.

I know this ties in to supporting more non‐package stuff in `by-name`, but I think this would at least have to be `package = { opentimelineio }: opentimelineio;` or something. (Also, we should probably call it `target` or something rather than `package`, because we can have aliases for package sets too.)

Is the idea that this makes `.override` work properly, compared to `{ mkAlias, opentimelineio }: mkAlias { release = "25.11"; target = opentimelineio; }`? Or is there a more fundamental reason that won’t work with this approach?
