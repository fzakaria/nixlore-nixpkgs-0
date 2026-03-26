From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: add an updater script, drop `-std=` override
Date: Thu, 26 Mar 2026 06:49:31 +0000
Message-ID: <501232.rc2992836056@nixpkgs.nixlore.dev>
In-Reply-To: <501232.patch.1c305889674f@nixpkgs.nixlore.dev>
References: <501232@nixpkgs.nixlore.dev> <501232.patch.1c305889674f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501232#discussion_r2992836056
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
> @@ -15,15 +16,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +      set -eu -o pipefail
> +
> +      # Expect the text in format of "Monkey's Audio 12.58 SDK"'.
> +      newVersion="$(curl -s https://monkeysaudio.com/developers.html |
> +        pcregrep -o1 "Monkey's Audio ([0-9.]+) SDK")"
> +      update-source-version ${finalAttrs.pname} "$newVersion"
> +    '';

Why do you think an update script is required? nixpkgs-update seems to update this package frequently and reliably. I understand perhaps the tendency to avoid relying on repology for that, but OTH I don't like the reliance on this somewhat nasty curl + grep command.

I might be satisfied with a `curl https://monkeysaudio.com/versionhistory.html | pup` (or use any other HTML parser) command - in this webpage the releases are listed much more consistently, and there are HTML tags that should be more reliable then what's in `developers.html`.
