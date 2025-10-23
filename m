From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vicinae: init at 0.15.5
Date: Thu, 23 Oct 2025 06:28:01 +0000
Message-ID: <451675.rc2454053344@nixpkgs.nixlore.dev>
In-Reply-To: <451675.patch.c3de6560800c@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev> <451675.patch.c3de6560800c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675#discussion_r2454053344
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    protobuf
> +    nodejs
> +    minizip-ng
> +    cmark-gfm
> +    libqalculate
> +  ];
> +  configurePhase = ''
> +    cmake -G Ninja -B build $cmakeFlags

```suggestion
    runHook preConfigure
    cmake -G Ninja -B build $cmakeFlags
    runHook postConfigure
```
