From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 16:30:33 +0000
Message-ID: <516146.rc3178411880@nixpkgs.nixlore.dev>
In-Reply-To: <516146.patch.71f087d90319@nixpkgs.nixlore.dev>
References: <516146@nixpkgs.nixlore.dev> <516146.patch.71f087d90319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516146#discussion_r3178411880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -10,16 +10,25 @@
> [...]
> +  # workspace is unused here. https://github.com/bitwarden/clients/pull/20480
> +  postPatch = ''
> +    substituteInPlace package-lock.json \
> +      --replace-fail '"@napi-rs/cli": "3.5.1"' '"@napi-rs/cli": "3.2.0"'
> +  '';
> +
> +  npmDepsFetcherVersion = 2;
> +  npmDepsHash = "sha256-NBhII5HySIkv0bCeWjH6MknX5NMp11Gwno7RnfCKgjc=";

```suggestion
  npmDepsHash = "sha256-uWAI7dEdjmX8oJragD6n4nhHW27nhL3ra/ifFtMQLmE=";
```

Stable does not have that
