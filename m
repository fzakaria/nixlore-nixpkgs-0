From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxwidgets_3_2, wxwidgets_3_3, fltk_1_3: enable strictDeps and structuredAttrs
Date: Mon, 07 Dec 2026 16:00:14 +0000
Message-ID: <598341.rc4828046979@nixpkgs.nixlore.dev>
In-Reply-To: <598341.rc4827809167@nixpkgs.nixlore.dev>
References: <598341@nixpkgs.nixlore.dev> <598341.rc4827809167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598341#discussion_r4828046979
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxwidgets_3_2/package.nix b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
> @@ -138,6 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit compat28 compat30 unicode;
>    };
>  
> +  # wx-config runs on the build platform
> +  postFixup = ''
> +    patchShebangs --build $out/lib/wx/config

Ah I'm indeed wrong, please ignore my comment.
