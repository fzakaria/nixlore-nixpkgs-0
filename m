From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 07 May 2026 18:12:27 +0000
Message-ID: <510072.rc3203734615@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc3198186629@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc3198186629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r3203734615
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  # Do not run pyTest, causes infinite recursion as `buildstream-plugins`
> +  # depends on `Buildstream`, and vice-versa for tests.
> +  # May be fixable by skipping certain tests? TODO.

I've removed this, as it only applies to `buildstream-plugins`. However, I'm not sure how I would do this with `passthru.tests`. In either case, its probably best to do it in a follow-up PR.
