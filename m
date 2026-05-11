From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 20:54:00 +0000
Message-ID: <514876.rc3222077804@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3221559837@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3221559837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3222077804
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

Actually, looking a little more closely at what's going on, it looks like the [`Makefile`](https://github.com/BenjaminJurke/cohomCalg/blob/7aa864b5655c91eb2afc79c419bbf2bf8a4f791b/Makefile#L43) is using `g++` for the `*.c` and the `*.cpp` files.  If the `Makefile` is modified to use the `CC` and `CXX` variables already given (if they exist) and to use `$(CCX)` on the `*.cpp` targets, I think all these problems go away.  This is maybe just a little too complicated to do with `sed` or `substituteInPlace`, so I think adding a patch is reasonable.  Also, I realized that we should probably switch to [the latest commit](https://github.com/BenjaminJurke/cohomCalg/commit/7aa864b5655c91eb2afc79c419bbf2bf8a4f791b) because it includes a couple of fixes since the last official release in 2017.
