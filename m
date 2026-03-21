From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:26:29 +0000
Message-ID: <501400.rc2970169846@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970169846
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/common.nix b/pkgs/development/libraries/webkit/common.nix
> @@ -220,7 +239,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>      in
>      [
>        "-DENABLE_INTROSPECTION=ON"
> -      "-DPORT=GTK"
> +      "-DPORT=${if useGtkPort then "GTK" else "WPE"}"

Once `port` is a string, this can be simplified:
```suggestion
      "-DPORT=${lib.toUpper port}"
```
