From: "nolight132" <nolight132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 19:13:22 +0000
Message-ID: <585536.rc4529345273@nixpkgs.nixlore.dev>
In-Reply-To: <585536.rc4527778065@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.rc4527778065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4529345273
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Whisper also supplies Parakeet and their shared ggml library.
> +  whisperSrc = fetchFromGitHub {
> +    owner = "ggml-org";
> +    repo = "whisper.cpp";
> +    rev = "v1.9.3";
> +    hash = "sha256-vro0I3t6IZ0lDJJjAveTkupLHKdVSaX4KhhWvwpya/g=";
> +  };

My bad, I didn't notice it packaged parakeet as well, I was kind of following what Arch had done. Now I see that upstream does this as well. What do you think about [this](https://github.com/vicinaehq/vicinae/blob/cbba6f819801fffb809aa1043fe9f5bc7fd5598f/nix/vicinae.nix#L51)? I think we should follow upstream here.

Opt-out seems reasonable.

Edit: I meant the `whisper-cpp.override` part, not editing its cmakeFlags directly.
