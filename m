From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 24 Jan 2026 22:09:33 +0000
Message-ID: <473267.rc2724655196@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2712568990@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2712568990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2724655196
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -60,6 +60,8 @@
>    # https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
>    serviceSupport ? true,
>    tracingSupport ? false,
> +  # Only build client libraries eg, for 32 bit games/applications on a 64 bit host
> +  clientLibOnly ? false,

I don't quite understand what you mean? We have this pattern in lots of places and defaults of both true and false.

```suggestion
  # Build the monado executables. Turn off if you only need the library bits.
  withExecutables ? true
```

(I don't know whether this also entails parts other than executables; adjust naming accordingly.)
