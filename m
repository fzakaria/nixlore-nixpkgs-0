From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayfire: 0.9.0 -> 0.10.0
Date: Tue, 02 Sep 2025 22:29:14 +0000
Message-ID: <439439.rc2317316696@nixpkgs.nixlore.dev>
In-Reply-To: <439439.rc2315880384@nixpkgs.nixlore.dev>
References: <439439@nixpkgs.nixlore.dev> <439439.rc2315880384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439439#discussion_r2317316696
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -24,18 +24,22 @@
>    pango,
>    nlohmann_json,
>    xorg,
> +  yyjson,
> +  wlroots_0_19,

```
$ cat pkgs/top-level/all-packages.nix | grep -A 5 "wayfire = callPackage ../applications"
  wayfire = callPackage ../applications/window-managers/wayfire/default.nix {
    wlroots = wlroots_0_17;
  };
  wf-config = callPackage ../applications/window-managers/wayfire/wf-config.nix { };

  wayfirePlugins = recurseIntoAttrs (
  ```
