From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: add support for macOS desktop notifications
Date: Sat, 10 Jan 2026 13:42:21 +0000
Message-ID: <478344.rc2678665111@nixpkgs.nixlore.dev>
In-Reply-To: <478344.patch.3e991220051d@nixpkgs.nixlore.dev>
References: <478344@nixpkgs.nixlore.dev> <478344.patch.3e991220051d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478344#discussion_r2678665111
X-GitHub-Login: Aleksanaa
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

Substituting the first path is probably a better idea. Applying patch only on darwin risks being ignored during updates.
