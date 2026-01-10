From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: add support for macOS desktop notifications
Date: Sat, 10 Jan 2026 14:14:13 +0000
Message-ID: <478344.rc2678703502@nixpkgs.nixlore.dev>
In-Reply-To: <478344.rc2678665111@nixpkgs.nixlore.dev>
References: <478344@nixpkgs.nixlore.dev> <478344.rc2678665111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478344#discussion_r2678703502
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
> @@ -32,6 +35,12 @@ buildPythonPackage rec {
>      hash = "sha256-Qga+nLVpSj0I3Y4Dk7u5s2ISrDp3acJjNiAFXnXGyu8=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    (replaceVars ./add-terminal-notifier-path.patch {
> +      terminalNotifierPath = "${lib.getExe' terminal-notifier "terminal-notifier"}";
> +    })

Thanks for taking a look!

> Substituting the first path is probably a better idea.during updates.

Good point, I now just insert the nix path at the first position of the list.

> Applying patch only on darwin risks being ignored 

The patch is now applied for all platforms. I wasn't sure whether applying this unconditionally would pull in the dependency also under Linux (where `terminal-notifier` is not available).
