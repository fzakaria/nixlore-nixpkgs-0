From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: add soundcloud
Date: Sun, 01 Mar 2026 15:46:05 +0000
Message-ID: <494559.rc2869264629@nixpkgs.nixlore.dev>
In-Reply-To: <494559.patch.8bdf36992c6f@nixpkgs.nixlore.dev>
References: <494559@nixpkgs.nixlore.dev> <494559.patch.8bdf36992c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494559#discussion_r2869264629
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcloudpy/default.nix b/pkgs/development/python-modules/soundcloudpy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "soundcloudpy" ];
> +
> +  meta = {
> +    description = "Python wrapper for the v2 SoundCloud API";
> +    homepage = "https://github.com/7x11x13/soundcloud.py";
> +    license = lib.licenses.mit;

This package is https://github.com/music-assistant/SoundcloudPy not https://github.com/7x11x13/soundcloud.py. They are not related.

This also explains the confusion about the license in https://github.com/NixOS/nixpkgs/pull/494559#discussion_r2863267748: https://github.com/music-assistant/SoundcloudPy is `asl20` while https://github.com/7x11x13/soundcloud.py is `mit`.

```suggestion
    description = "Client for async connection to the Soundcloud api";
    homepage = "https://github.com/music-assistant/SoundcloudPy";
    license = lib.licenses.asl20;
```

I took the description from https://github.com/music-assistant/SoundcloudPy/blob/0.1.4/pyproject.toml#L5 but feel free to modify it as you see fit, as long as it is different from `soundcloud-v2`.
