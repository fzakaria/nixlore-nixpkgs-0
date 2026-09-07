From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: init at 1.0.4
Date: Mon, 07 Sep 2026 20:24:19 +0000
Message-ID: <560993.rc3952443215@nixpkgs.nixlore.dev>
In-Reply-To: <560993.patch.8804d221b821@nixpkgs.nixlore.dev>
References: <560993@nixpkgs.nixlore.dev> <560993.patch.8804d221b821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560993#discussion_r3952443215
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    gitMinimal
> +  ];
> +
> +  checkFlags = [
> +    "--skip=search::tests::stats_requests_match_detail_so_spans_are_available_to_count"
> +  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [

```suggestion
  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
```
nit: i think this is implied now that x86 support is dropped?
