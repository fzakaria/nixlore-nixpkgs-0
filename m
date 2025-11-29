From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPackages.sendtokodi: add deno to the kodi `PATH`
Date: Sat, 29 Nov 2025 10:49:37 +0000
Message-ID: <466014.rc2572950014@nixpkgs.nixlore.dev>
In-Reply-To: <466014.patch.f33e202fe031@nixpkgs.nixlore.dev>
References: <466014@nixpkgs.nixlore.dev> <466014.patch.f33e202fe031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466014#discussion_r2572950014
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/wrapper.nix b/pkgs/applications/video/kodi/wrapper.nix
> @@ -28,6 +28,14 @@ let
> [...]
> +
> +  # each kodi addon can ask to add packages to the kodi PATH.
> +  # E.g. sendtokodi asks to add deno. See any addon that supplies `passthru.pathPackages`.
> +  pathPackages =
> +    let
> +      addonsHavingPathPackages = lib.filter (addon: addon ? pathPackages) addons;
> +    in
> +    lib.flatten (map (addon: addon.pathPackages) addonsHavingPathPackages);

```suggestion
      addonsHavingPathPackages = lib.filter (addon: addon ? passthru.pathPackages) addons;
    in
    lib.flatten (map (addon: addon.passthru.pathPackages) addonsHavingPathPackages);
```
