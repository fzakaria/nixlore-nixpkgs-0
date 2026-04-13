From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Mon, 13 Apr 2026 05:24:17 +0000
Message-ID: <502829.rc3071008567@nixpkgs.nixlore.dev>
In-Reply-To: <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev> <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829#discussion_r3071008567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # e2e tests require SSH connections to test hosts
> +  checkFlags = [
> +    "-skip"
> +    "^TestE2E"
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = nerdlog; };

Nit: Personally, I prefer `versionCheckHook` over this, since it makes the package deliberately to fail if the wrong version is installed.  On the other hand, `passthru` is not a phase, and we can't know it's failing unless we manually run it.
