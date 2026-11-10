From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 16:48:53 +0000
Message-ID: <585536.rc4527778065@nixpkgs.nixlore.dev>
In-Reply-To: <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4527778065
X-GitHub-Login: MiniHarinn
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

lets use `whisper-cpp` from nixpkgs, i would also suggest gating it behind option like `wwithLocalAI ? true`, so people can opt out.
