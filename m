From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnice: 0.1.23 -> 0.1.24
Date: Tue, 15 Sep 2026 12:16:31 +0000
Message-ID: <561344.rc4015456803@nixpkgs.nixlore.dev>
In-Reply-To: <561344.rc4001464871@nixpkgs.nixlore.dev>
References: <561344@nixpkgs.nixlore.dev> <561344.rc4001464871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561344#discussion_r4015456803
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -65,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      substituteInPlace docs/reference/libnice/meson.build \
>        --replace-fail "version: '<1.30', " ""
> +  ''
> +  # Manually remove failing tests until we have disabledTests for meson
> +  # The failures are due to the sandbox restricting network sockets
> +  + lib.optionalString finalAttrs.finalPackage.doCheck ''

I think my rationale at the time was that I didn't trust this fiddling not to break in some future update, and the condition would allow just outright disabling tests as a hotfix while keeping the patching there for reference.
But I don't have any hard feelings, so I removed it. I kept the formatting though so the comment is closer to the patching it references.

I just hope I'll be able to get #552282 to land soon which would simplify the meson test disabling mess :D
(I've recently refactored and looked at lots of packages using meson, and a very significant portion of them don't use tests simply because one or two tests are failing)
