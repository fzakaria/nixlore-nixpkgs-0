From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Tue, 12 Aug 2025 16:12:36 +0000
Message-ID: <430136.rc2270466459@nixpkgs.nixlore.dev>
In-Reply-To: <430136.patch.725442d69ca3@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.patch.725442d69ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2270466459
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conman/package.nix b/pkgs/by-name/co/conman/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    freeipmi # For libipmiconsole.so.2
> +    tcp_wrappers # For libwrap.so.0
> +    expect # For conman/*.exp scripts
> +  ];
> +

and 
```suggestion
  enableParallelBuilding = true;
```
won't hurt (it's `false` for Make by default, but this project builds fine with parallel Make)
(the program still compiles p quickly, it only shaves off like 3-5 seconds on a CPU from within the last 10 years)
