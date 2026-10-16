From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: use DYLD_FALLBACK_LIBRARY_PATH for gpgme on darwin
Date: Fri, 16 Oct 2026 02:50:21 +0000
Message-ID: <573219.rc4290376359@nixpkgs.nixlore.dev>
In-Reply-To: <573219.patch.0a3ce7ddb314@nixpkgs.nixlore.dev>
References: <573219@nixpkgs.nixlore.dev> <573219.patch.0a3ce7ddb314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573219#discussion_r4290376359
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
> @@ -22,10 +23,13 @@ browser: args:
> [...]
> -    # `gpgme` in `LD_LIBRARY_PATH`; we do this below.
> +    # `gpgme` on the dynamic loader's search path; we do this below.
> +    # dyld ignores `LD_LIBRARY_PATH`, so Darwin needs `DYLD_FALLBACK_LIBRARY_PATH`.
>      buildCommand = old.buildCommand + ''
>        wrapProgram "$executablePath" \
> -        --prefix LD_LIBRARY_PATH ':' "${lib.makeLibraryPath [ gpgme ]}" \
> +        --prefix ${
> +          if stdenv.hostPlatform.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH"

I am not convinced that fallback is better than DYLD_LIBRARY_PATH. For one, Linux LD_LIBRARY_PATH behavior is closer to DYLD_LIBRARY_PATH. And fallback seems to allow to inject gpgme .dylib as ambient dependency from the outside depending on whether the user happened to set DYLD_LIBRARY_PATH accordingly. Why would we want that?

Please clarify.
