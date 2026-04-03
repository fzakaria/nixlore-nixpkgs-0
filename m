From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Fri, 03 Apr 2026 19:01:00 +0000
Message-ID: <503933.rc3034001837@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3034001837
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -40,16 +32,20 @@ let
>  
>    pythonPath = python.pkgs.makePythonPath providerDependencies;
>  in
> +
> +assert
> +  (lib.elem "ariacast" providers) -> throw "music-assistant: ariacast has not been packaged, yet.";

Why bother carrying `./ariacast.patch` if it is not packaged yet? This just adds churn for something that is currently broken for no reason.
