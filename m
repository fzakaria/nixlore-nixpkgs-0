From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: document roles-vs-enabled distinction and config ephemerality
Date: Sat, 18 Jul 2026 15:02:02 +0000
Message-ID: <541301.rc3608583302@nixpkgs.nixlore.dev>
In-Reply-To: <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
References: <541301@nixpkgs.nixlore.dev> <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541301#discussion_r3608583302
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

```suggestion
                    Assigning the `audio`, `detect`, or `record` role does not
                    enable that feature. It must also be enabled in the camera
                    configuration.
```

I think this is the extent to which I would nudge users to figure out the camera enable toggles.
