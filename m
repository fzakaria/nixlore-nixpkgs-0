From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings.concatLines: call concatStringsSep directly
Date: Fri, 03 Apr 2026 14:01:02 +0000
Message-ID: <506077.rc3032985800@nixpkgs.nixlore.dev>
In-Reply-To: <506077.patch.d7e6988c9b7b@nixpkgs.nixlore.dev>
References: <506077@nixpkgs.nixlore.dev> <506077.patch.d7e6988c9b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506077#discussion_r3032985800
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -337,7 +337,7 @@ rec {
>  
>    /**
>      Concatenate a list of strings, adding a newline at the end of each one.
> -    Defined as `concatMapStrings (s: s + "\n")`.
> +    Defined as `str: concatStringsSep "\n" str + "\n"`.

I would rather prefer to remove this line entirely. But not a blocker per-se
