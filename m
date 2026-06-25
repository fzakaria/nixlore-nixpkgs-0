From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:21:29 +0000
Message-ID: <535307.rc3475945886@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475945886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -626,8 +626,11 @@ in
> [...]
>    };
> -  freenet = runTest ./freenet.nix;
> -  freeswitch = runTest ./freeswitch.nix;
> +  freenet = handleTest ./freenet.nix { };
> +  freescout = import ./freescout {
> +    inherit runTest;
> +  };
> +  freeswitch = handleTest ./freeswitch.nix { };

We don't want to add more tests using the old helper.
