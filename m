From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activemq-cpp: init at 3.9.5
Date: Mon, 14 Sep 2026 10:24:13 +0000
Message-ID: <561940.rc4004233992@nixpkgs.nixlore.dev>
In-Reply-To: <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
References: <561940@nixpkgs.nixlore.dev> <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561940#discussion_r4004233992
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/activemq-cpp/package.nix b/pkgs/by-name/ac/activemq-cpp/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    libtool
> +    pkg-config
> +  ];
> +

```suggestion
env = lib.optionalAttrs stdenv.cc.isClang {
  CFLAGS = "-std=gnu11";
  CXXFLAGS = "-std=gnu++11";
};
```

Looks like C11/C++11 is required to build this package. These flags are therefore needed to build it on Darwin with Clang.
