From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Tue, 01 Sep 2026 20:23:52 +0000
Message-ID: <548899.rc3908105288@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3908105288
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loops-server/package.nix b/pkgs/by-name/lo/loops-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ln -s /run/loops-server/storage/app/public $out/public/storage
> +    ln -s /run/loops-server/storage/app/public/videos $out/public/videos
> +    ln -s /run/loops-server/.env $out/.env
> +    ln -s /run/loops-server $out/bootstrap
> +  '';
> +
> +  passthru = {
> +    inherit (nixosTests) loops-server;

```suggestion
    tests = { inherit (nixosTests) loops-server; };
```
