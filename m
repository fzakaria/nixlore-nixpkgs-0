From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sun, 09 Aug 2026 11:40:09 +0000
Message-ID: <550244.rc3743652767@nixpkgs.nixlore.dev>
In-Reply-To: <550244.rc3741513158@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev> <550244.rc3741513158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3743652767
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath runtimePath}
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

This is a good change. I'm not sure why they went with Python 3.11 in the first place? Maybe to ensure as much compatibility with Python that comes prepackaged macOS/Linux? Or maybe to ensure maximal compatibility with anything on Pypi?
With Nix this isn't so much of a concern obviously, as you can make it whatever you wish.

So I guess the question becomes on of two options:
1. We use your solution here. This ensures it correct with what prime-agent may expect but I am  worried prone to brittleness, if they change `bootstrap.ts`.
2. Use your idea with `nodejs` and just pin to `python3`?

What do you think?
