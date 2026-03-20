From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrsistent: 0.20.0 -> 0.21.0
Date: Fri, 20 Mar 2026 10:12:58 +0000
Message-ID: <489128.rc2964946728@nixpkgs.nixlore.dev>
In-Reply-To: <489128.rc2964905298@nixpkgs.nixlore.dev>
References: <489128@nixpkgs.nixlore.dev> <489128.rc2964905298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489128#discussion_r2964946728
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix
> @@ -1,29 +1,32 @@
> [...]
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [ six ];
> +  dependencies = [
> +    six
> +    typing-extensions
> +  ];

Good point! I removed those, though I had to move `typing-extensions` to the test dependencies.
