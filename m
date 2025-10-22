From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Wed, 22 Oct 2025 18:48:44 +0000
Message-ID: <454551.rc2453050747@nixpkgs.nixlore.dev>
In-Reply-To: <454551.patch.3fbc67c71530@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.patch.3fbc67c71530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2453050747
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-niri/package.nix b/pkgs/by-name/ii/iio-niri/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "Listen to iio-sensor-proxy and updates Niri output orientation depending on the accelerometer orientation.";
> +    homepage = "https://github.com/Zhaith/iio-niri";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ zhaithizaliel ];
> +    mainProgram = "iio-niri";
> +    platforms = platforms.linux;
> +  };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon. Just prepend `lib.` where necessary, it's just 4 chars
```suggestion
  meta = {
    description = "Listen to iio-sensor-proxy and updates Niri output orientation depending on the accelerometer orientation";
    homepage = "https://github.com/Zhaith-Izaliel/iio-niri";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ zhaithizaliel ];
    mainProgram = "iio-niri";
    platforms = lib.platforms.linux;
  };
```
