From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motus: init at 0.4.0
Date: Mon, 04 May 2026 13:42:20 +0000
Message-ID: <516408.rc3181954172@nixpkgs.nixlore.dev>
In-Reply-To: <516408.rc3181836057@nixpkgs.nixlore.dev>
References: <516408@nixpkgs.nixlore.dev> <516408.rc3181836057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516408#discussion_r3181954172
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motus/package.nix b/pkgs/by-name/mo/motus/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  # The CLI crate version was not bumped to match the v0.4.0 release tag:
> +  # https://github.com/oleiade/motus/issues/58
> +  preVersionCheck = ''
> +    version="0.3.1"
> +  '';

I think that's a good idea because otherwise people using this package will be confused when calling `--version`.
