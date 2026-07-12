From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sun, 12 Jul 2026 12:45:39 +0000
Message-ID: <535285.rc3566321021@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3562933821@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3562933821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3566321021
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +        npmDeps = fetchNpmDeps {
> +          inherit (finalAttrs) src;
> +          hash = "sha256-Qr2ZUmHr0YEUQOebYQxhCRKXZmGO2t/ur2J7QMDK+JQ=";
> +        };
> +
> +        postPatch = ''
> +          substituteInPlace pyproject.toml \
> +            --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'

Yeah, I added it.
Sorry for not communicating clearly, I think what I wanted to get across is that I'd appreciate a link to a PR if a review suggests using a feature which was literally only added a few days before. For a few minutes I was quite confused because I couldn't find anything on `pyprojectVersionPatchHook` and didn't expect it to be this new.
