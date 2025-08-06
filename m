From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Wed, 06 Aug 2025 23:23:45 +0000
Message-ID: <430205.rc2258518137@nixpkgs.nixlore.dev>
In-Reply-To: <430205.rc2258485958@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev> <430205.rc2258485958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#discussion_r2258518137
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -765,8 +765,18 @@ in
> [...]
> +      _module.args = { inherit kanidmVersion; };
> +    };
> +  kanidm-provisioning =
> +    kanidmVersion:
> +    runTest {
> +      imports = [ ./kanidm-provisioning.nix ];
> +      _module.args = { inherit kanidmVersion; };
> +    };

That’s fine with me. I was building through the package entry obviously and forgot about the nixosTests entry. 

And yes I’d like to avoid having to update the tests every quarter as well.
