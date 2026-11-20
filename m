From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vacask: 0.3.3 -> 0.3.4
Date: Fri, 20 Nov 2026 11:28:49 +0000
Message-ID: <590780.rc4641886170@nixpkgs.nixlore.dev>
In-Reply-To: <590780.patch.81975b560970@nixpkgs.nixlore.dev>
References: <590780@nixpkgs.nixlore.dev> <590780.patch.81975b560970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590780#discussion_r4641886170
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
> @@ -58,15 +60,14 @@ in
> [...]
> -  src = fetchFromCodeberg {
> -    owner = "arpadbuermen";
> -    repo = "VACASK";
> -    tag = "_${finalAttrs.version}";
> -    hash = "sha256-eU3SuJPqxqc8QO5k4Jb/9zc8V2JQ1VP1bPEoJ6KCi/c=";
> +  src = fetchgit {
> +    url = "https://codeberg.org/arpadbuermen/VACASK.git";
> +    rev = "_${finalAttrs.version}";

We should still keep using `tag` to guard against branches with the same name.

```suggestion
    tag = "_${finalAttrs.version}";
```
