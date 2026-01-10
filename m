From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: add support for macOS desktop notifications
Date: Sat, 10 Jan 2026 16:33:29 +0000
Message-ID: <478344.rc2678802811@nixpkgs.nixlore.dev>
In-Reply-To: <478344.rc2678731586@nixpkgs.nixlore.dev>
References: <478344@nixpkgs.nixlore.dev> <478344.rc2678731586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478344#discussion_r2678802811
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
> @@ -32,6 +35,12 @@ buildPythonPackage rec {
>      hash = "sha256-Qga+nLVpSj0I3Y4Dk7u5s2ISrDp3acJjNiAFXnXGyu8=";
>    };
>  
> +  patches = [
> +    (replaceVars ./add-terminal-notifier-path.patch {
> +      terminalNotifierPath = "${lib.getExe' terminal-notifier "terminal-notifier"}";
> +    })
> +  ];

I see, sorry for the misunderstanding. I'm now using the substitute instead of the patch.
