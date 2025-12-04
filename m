From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-meta: 0.5.3 -> 25.12
Date: Thu, 04 Dec 2025 00:13:42 +0000
Message-ID: <452614.rc2586993085@nixpkgs.nixlore.dev>
In-Reply-To: <452614.patch.353d6e43424a@nixpkgs.nixlore.dev>
References: <452614@nixpkgs.nixlore.dev> <452614.patch.353d6e43424a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452614#discussion_r2586993085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
> @@ -15,21 +15,29 @@
> [...]
>    subPackages = [ "cmd/mautrix-meta" ];
>  
>    src = fetchFromGitHub {
>      owner = "mautrix";
>      repo = "meta";
> -    rev = "v${version}";
> -    hash = "sha256-k23ygwKQjKFov/8TJ6BKlcgIv5Jsy7oSBjcCCS5YVm4=";
> +    inherit tag;

```suggestion
    tag = "v0.${lib.replaceString "." "" version}.0"
```
