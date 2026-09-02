From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-required-mounts: Gracefully exit when derivation is absent
Date: Wed, 02 Sep 2026 09:21:40 +0000
Message-ID: <559053.rc3912609942@nixpkgs.nixlore.dev>
In-Reply-To: <559053.patch.de49de0a75f6@nixpkgs.nixlore.dev>
References: <559053@nixpkgs.nixlore.dev> <559053.patch.de49de0a75f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559053#discussion_r3912609942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -55,14 +56,15 @@ class Pattern(TypedDict):
>  
>  def parse_derivation(
>      derivation_path: PathString, nix_exe: PathString | None
> -) -> dict:
> +) -> Optional[dict]:

```suggestion
) -> dict | None:
```
is the new _official_ way ;)
