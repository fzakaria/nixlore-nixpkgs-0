From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: document roles-vs-enabled distinction and config ephemerality
Date: Sat, 18 Jul 2026 14:56:21 +0000
Message-ID: <541301.rc3608575065@nixpkgs.nixlore.dev>
In-Reply-To: <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
References: <541301@nixpkgs.nixlore.dev> <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541301#discussion_r3608575065
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -89,7 +89,27 @@ let
> [...]
> +                      `cameras.<name>.detect.enabled` is `true`
> +                    - `record` stores recording segments only when
> +                      `cameras.<name>.record.enabled` is `true`
> +
> +                    For example, a camera with the `detect` role but no
> +                    `detect.enabled = true` will still capture a detect
> +                    stream and run motion detection (motion is on by
> +                    default), but will never produce object detections.

I don't think we should go beyond the upstream documentation like that in options documentation. Feel free to point these things out on a Wiki article instead.

The reference configuration already states

```
          # Required: list of roles for this stream. valid values are: audio,detect,record
          # NOTICE: In addition to assigning the audio, detect, and record roles
          # they must also be enabled in the camera config.
          roles:
            - audio
            - detect
            - record
```

I think we should avoid duplicating and expanding on that here, since it is prone to cause drift and a maintenance burden.
