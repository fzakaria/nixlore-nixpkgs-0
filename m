From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:50:38 +0000
Message-ID: <565611.rc4253026101@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253026101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  postPatch = ''
> +    # libcvextern.so and the managed Emgu.CV assembly have to come from the
> +    # same Emgu CV release, or P/Invoke entry points go missing at runtime, on
> +    # whichever code path happens to need them. Fail the build rather than let
> +    # the two pins drift apart on an update.
> +    if ! grep -q 'Include="Emgu.CV" Version="${emgucv.version}\.' UVtools.Core/UVtools.Core.csproj; then
> +      echo "Emgu.CV no longer matches emgucv ${emgucv.version};" \
> +        "the emgucv package needs updating alongside this one." >&2

```suggestion
      echo "Emgu.CV does not match emgucv ${emgucv.version}; the emgucv package needs updating alongside this one." >&2
```
