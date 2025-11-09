From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-winrm-py: init at 1.5.0
Date: Sun, 09 Nov 2025 10:08:02 +0000
Message-ID: <459876.rc2507822647@nixpkgs.nixlore.dev>
In-Reply-To: <459876.patch.fa819afd505d@nixpkgs.nixlore.dev>
References: <459876@nixpkgs.nixlore.dev> <459876.patch.fa819afd505d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459876#discussion_r2507822647
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # Add the C library if Kerberos is enabled
> +  buildInputs = lib.optionals enableKerberos [ libkrb5 ];
> +
> +  # Removes the additional binary ewp
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail '            "ewp = evil_winrm_py.evil_winrm_py:main",' ""

```suggestion
      --replace-fail '"ewp = evil_winrm_py.evil_winrm_py:main",' ""
```
