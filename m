From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.27.2 -> 0.31.0
Date: Thu, 23 Jul 2026 07:19:21 +0000
Message-ID: <535791.rc3636259358@nixpkgs.nixlore.dev>
In-Reply-To: <535791.rc3629529018@nixpkgs.nixlore.dev>
References: <535791@nixpkgs.nixlore.dev> <535791.rc3629529018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535791#discussion_r3636259358
X-GitHub-Login: geri1701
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

Thanks for clarifying. I have now submitted the patch upstream (RogueOneEcho/caesura#247) and updated this PR to use `fetchpatch2`.
