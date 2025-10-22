From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Wed, 22 Oct 2025 17:10:18 +0000
Message-ID: <450469.rc2452765485@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc2446473263@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc2446473263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2452765485
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  pname = "within";
> +  version = "1.1.4";
> +  homepage = "https://github.com/sjmulder/within";
> +in
> +stdenv.mkDerivation {

Looking at #277994, it would appear that `repo = pname` is also discouraged. I've opted to reuse `finalAttrs.version` and write out everything else (based on https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-3264779654). I also replaced `sha256` with `hash` per #325892. Let me know what you think.
