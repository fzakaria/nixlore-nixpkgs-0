From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.27.2 -> 0.31.0
Date: Wed, 22 Jul 2026 10:38:20 +0000
Message-ID: <535791.rc3629529018@nixpkgs.nixlore.dev>
In-Reply-To: <535791.patch.4958cbdb484d@nixpkgs.nixlore.dev>
References: <535791@nixpkgs.nixlore.dev> <535791.patch.4958cbdb484d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535791#discussion_r3629529018
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -16,29 +18,45 @@ let
> [...]
> +    # widths so the spectrogram tests can run with nixpkgs' sox_ng.
> +    substituteInPlace crates/core/src/utils/testing/snapshots/file_snapshot.rs \
> +      --replace-fail '        if let (Some(actual_audio), Some(stored_audio)) = (&mut actual.audio, &stored.audio) {' '        if (actual.filename.ends_with(".full.png") || actual.filename.ends_with(".zoom.png"))
> +            && let (Some(actual_image), Some(stored_image)) = (&mut actual.image, &stored.image)
> +        {
> +            actual_image.width = stored_image.width;
> +        }
> +        if let (Some(actual_audio), Some(stored_audio)) = (&mut actual.audio, &stored.audio) {'

As mentioned earlier, I'd suggest trying to make this a patch to upstream (which could be fetched with `fetchpatch` while we wait for it to be merged and released).

If they reject it, please make this a into a patch, rather than a call to `substituteInPlace`.
