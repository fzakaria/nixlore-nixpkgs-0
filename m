From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 18 Oct 2026 19:30:03 +0000
Message-ID: <538226.rc4308413538@nixpkgs.nixlore.dev>
In-Reply-To: <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r4308413538
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamWithMillennium/package.nix b/pkgs/by-name/st/steamWithMillennium/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  extraLibraries =
> +    pkgs: (prevArgs.extraLibraries or (_: [ ])) pkgs ++ extraLibraries pkgs ++ [ millennium ];
> +
> +  extraProfile =
> +    (prevArgs.extraProfile or "")
> +    + extraProfile
> +    + ''

```suggestion
    + ''
      mkdir -p "$HOME"/.local/share/Steam/ubuntu12_{32,64}
```

Otherwise on a machine without Steam at all gets this:

```
ln: failed to create symbolic link '/home/keenan/.local/share/Steam/ubuntu12_32/libXtst.so.6': No such file or directory
ln: failed to create symbolic link '/home/keenan/.local/share/Steam/ubuntu12_64/libXtst.so.6': No such file or directory
bin_steam.sh[125208]: Setting up Steam content in /home/keenan/.local/share/Steam
steam.sh[125208]: Running Steam on nixos 26.11 64-bit
steam.sh[125208]: STEAM_RUNTIME is enabled automatically
setup.sh[125274]: Updating Steam runtime environment...
setup.sh[125274]: Forced use of runtime version for 32-bit libcurl-gnutls.so.4
steam.sh[125208]: Log already open
steam.sh[125208]: Steam client's requirements are satisfied
```

Had to run it a second time for Millennium to work
