From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:36:47 +0000
Message-ID: <501400.rc2970194706@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970194706
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/webkitgtk.nix b/pkgs/development/libraries/webkit/webkitgtk.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ...
> +}@args:
> +let
> +  abiVersion = if lib.versionAtLeast gtk4.version "4.0" then "6.0" else "4.1";
> +in
> +callPackage ./common.nix (
> +  {
> +    useGtkPort = true;

For consistency with the `port = "wpe"` suggestion in `wpewebkit.nix`:
```suggestion
    port = "gtk";
```
