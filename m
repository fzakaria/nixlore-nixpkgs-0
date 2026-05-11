From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 20:03:52 +0000
Message-ID: <514876.rc3221788627@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3221559837@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3221559837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3221788627
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "BenjaminJurke";
> +    repo = "cohomCalg";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-9kKKfb8STiCjaHiWgYEQsERNTnOXlwN8axIBJHg43zk=";
> +  };
> +

> I remember running into this issue with cohomcalg at some point in the past.

Okay.  I also had to add `CPPFLAGS=-std=c++11` to make the `clang` build work (one of the files uses the `register` keyword, which `g++` warns about and `clang` throws an error for when using the C++17 standard).  As far as I can tell, removing the `register` keyword changes nothing, but this seems like the less destructive option.
