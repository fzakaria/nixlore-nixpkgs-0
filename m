From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Wed, 09 Sep 2026 19:04:03 +0000
Message-ID: <552262.rc3972031680@nixpkgs.nixlore.dev>
In-Reply-To: <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3972031680
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +      inherit (stdenv.hostPlatform) node isx86_64;
> +      arch = if isx86_64 then "x64-baseline" else node.arch;
> +    in
> +    "pi_natives.${node.platform}-${arch}.node";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "omp";
> +  version = "17.3.0";

```suggestion
  version = "18.1.15";
```

Would be best to init on the latest version. I ran nix-update to do a test and it did the needful.
