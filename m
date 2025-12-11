From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifitui: init at 0.8.0
Date: Thu, 11 Dec 2025 16:48:33 +0000
Message-ID: <469923.rc2611328202@nixpkgs.nixlore.dev>
In-Reply-To: <469923.patch.b7bd3d82d118@nixpkgs.nixlore.dev>
References: <469923@nixpkgs.nixlore.dev> <469923.patch.b7bd3d82d118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469923#discussion_r2611328202
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildGoModule rec {
> +  pname = "wifitui";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "shazow";
> +    repo = "wifitui";
> +    tag = "v${version}";

`buildGoModule` now has a fixed-point argument so it's good to use that as it integrates with the override system.
```suggestion
buildGoModule (finalAttrs: {
  pname = "wifitui";
  version = "0.8.0";

  src = fetchFromGitHub {
    owner = "shazow";
    repo = "wifitui";
    tag = "v${finalAttrs.version}";
```
