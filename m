From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libultrahdr: init at 1.4.0
Date: Sun, 12 Oct 2025 13:52:59 +0000
Message-ID: <451276.rc2424103995@nixpkgs.nixlore.dev>
In-Reply-To: <451276.patch.33c1d09f22cc@nixpkgs.nixlore.dev>
References: <451276@nixpkgs.nixlore.dev> <451276.patch.33c1d09f22cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451276#discussion_r2424103995
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  patches = [
> +    (replaceVars ./gtest.patch {
> +      GTEST_INCLUDE_DIRS = "${gtest.dev}/include";

```suggestion
      GTEST_INCLUDE_DIRS = "${lib.getDev gtest}/include";
```
