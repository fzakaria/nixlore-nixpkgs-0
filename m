From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: list completion scripts' licenses
Date: Wed, 09 Sep 2026 16:44:35 +0000
Message-ID: <560333.rc3970898502@nixpkgs.nixlore.dev>
In-Reply-To: <560333.patch.76e65e6d7c3a@nixpkgs.nixlore.dev>
References: <560333@nixpkgs.nixlore.dev> <560333.patch.76e65e6d7c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560333#discussion_r3970898502
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
> @@ -140,7 +140,11 @@ stdenv.mkDerivation (finalAttrs: {
>        completion, shell functions (with autoloading), a history mechanism, and
>        a host of other features.
>      '';
> -    license = lib.licenses.mit-modern;
> +    license = [
> +      lib.licenses.mit-modern
> +      lib.licenses.gpl2Only # _osc, _qdbus, _zypper

```suggestion
      # Upstream distributes some non-MIT licensed completion scripts, vendored
      # from other sources, hence we need to specify their license headers here.
      # This is a bit annoying but upstream seems to be somewhat aware of this
      # issue, see: https://www.zsh.org/mla/workers/2026/msg00725.html
      lib.licenses.gpl2Only # _osc, _qdbus, _zypper
```
