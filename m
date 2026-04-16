From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Thu, 16 Apr 2026 23:53:31 +0000
Message-ID: <503416.rc3097065984@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081108723@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081108723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3097065984
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    libxkbcommon.dev
> +    gtk4-layer-shell.dev
> +    gtksourceview5
> +    udev
> +
> +    # for generating libcava bindings
> +    pipewire.dev
> +    fftw.dev

`libpulseaudio` can stay in build input. I am however concerned about `pipewire.dev` and other dev outputs above. We should only keep those in buildInputs that are needed.

Could you add a comment like this?

```
      # Not sure why ".dev" is needed here, but CMake doesn't find libxkbcommon otherwise
```

We shouldn't need the dev output at runtime, perhaps this need to be reported to upstream.
