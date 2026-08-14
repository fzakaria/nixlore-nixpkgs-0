From: "NonsensicalNickname" <NonsensicalNickname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xroar: init at 1.13.0.dev-unstable-2026-08-07
Date: Fri, 14 Aug 2026 01:54:21 +0000
Message-ID: <552319.rc3780441210@nixpkgs.nixlore.dev>
In-Reply-To: <552319.rc3777573721@nixpkgs.nixlore.dev>
References: <552319@nixpkgs.nixlore.dev> <552319.rc3777573721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552319#discussion_r3780441210
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xroar/package.nix b/pkgs/by-name/xr/xroar/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "xroar --version";
> +      inherit (finalAttrs) version;
> +    };
> +  };

I have not made this change yet as there didn't seem to be a way to trim the version from finalAttrs when using versionCheckHook, but I'm not sure about doing `version = "XRoar ${builtins.elemAt (lib.splitString "-" version) 0}";`.
