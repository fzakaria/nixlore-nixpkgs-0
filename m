From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 14:50:58 +0000
Message-ID: <444470.rc2376071758@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.1acd8658f091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376071758
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  attributePathToSplice ? [ "cygwin" ],
> +}:
> +
> +let
> +  otherSplices = generateSplicesForMkScope attributePathToSplice;
> +in
> +makeScopeWithSplicing' {
> +  inherit otherSplices;

This will never need to be configured so I would just hardcode it

```suggestion
}:
makeScopeWithSplicing' {
  otherSplices = generateSplicesForMkScope "cygwin";
```
