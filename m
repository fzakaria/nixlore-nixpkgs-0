From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.54 -> 1.11.1
Date: Thu, 27 Aug 2026 13:08:34 +0000
Message-ID: <550174.rc3871987646@nixpkgs.nixlore.dev>
In-Reply-To: <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
References: <550174@nixpkgs.nixlore.dev> <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550174#discussion_r3871987646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
> @@ -29,30 +28,35 @@
> [...]
> +  version = "1.11.1";
>  
>    src = fetchFromGitHub {
>      repo = "workrave";
>      owner = "rcaelers";
> -    rev = "v" + lib.concatStringsSep "_" (lib.splitVersion finalAttrs.version);
> -    sha256 = "sha256-pbMkzwxgKc4vjFhBeOf513hFytYiTPST19L8Nq4CVTg=";
> +    tag = ("v" + (lib.replaceString "." "_" finalAttrs.version));

```suggestion
    tag = "v" + lib.replaceString "." "_" finalAttrs.version;
```
