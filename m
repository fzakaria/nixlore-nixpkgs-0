From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.{ft2-clone,pt2-clone,sfxr-qt}: fix
Date: Tue, 20 Jan 2026 15:10:47 +0000
Message-ID: <474389.rc2708782660@nixpkgs.nixlore.dev>
In-Reply-To: <474389.patch.7c02395ba399@nixpkgs.nixlore.dev>
References: <474389@nixpkgs.nixlore.dev> <474389.patch.7c02395ba399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474389#discussion_r2708782660
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ft2-clone.nix b/nixos/tests/ft2-clone.nix
> @@ -11,15 +11,20 @@
>        imports = [
>          ./common/x11.nix
>        ];
> +
> +      boot.kernelModules = [ "snd-dummy" ];
> +      hardware.pulseaudio = {

https://github.com/NixOS/nixpkgs/pull/369391
```
trace: evaluation warning: The option `hardware.pulseaudio' defined in `/home/puna/.cache/nixpkgs-review/pr-474389/nixpkgs/nixos/tests/ft2-clone.nix' has been renamed to `services.pulseaudio'.
```

```suggestion
      services.pulseaudio = {
```

Same evaluation warning in the other two.
