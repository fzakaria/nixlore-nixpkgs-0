From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 09:16:56 +0000
Message-ID: <436358.rc2296582685@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296582685
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-unwrapped/package.nix b/pkgs/by-name/gr/gradle-unwrapped/package.nix
> @@ -0,0 +1,5 @@
> +{
> +  gradle_8-unwrapped,
> +  ...
> +}@args:
> +gradle_8-unwrapped.override args

I think this pattern might be what @emilazy meant with "breaks the API surface" in https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291973459 ?

Aka, overriding `gradle-unwrapped` will not be possible anymore, IIUC. You could only override `gradle_8-unwrapped` nothing else.

I think these have to stay in `all-packages` - they are essentially just aliases.

Haven't thought too much about the other cases, but I think this applies to all of them (?).

(Edit: Maybe overriding also works, but it's a bit confusing to have this layer of `callPackage` in there - something feels odd, I don't know what exactly)
