From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Mon, 11 Aug 2025 23:26:37 +0000
Message-ID: <431097.rc2268221429@nixpkgs.nixlore.dev>
In-Reply-To: <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev> <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#discussion_r2268221429
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplift/package.nix b/pkgs/by-name/up/uplift/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  vendorHash = "sha256-mjhNgy/QGHVdujmy94NQaoyvfrVmsIKZS3uWYK1XQr0=";
> +
> +  ldflags = with finalAttrs.src; [
> +    "-s"
> +    "-w"
> +    "-X=github.com/gembaadvantage/uplift/internal/version.version=${tag}"
> +    "-X=github.com/gembaadvantage/uplift/internal/version.gitCommit=${tag}"

```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X=github.com/gembaadvantage/uplift/internal/version.version=v${finalAttrs.version}"
    "-X=github.com/gembaadvantage/uplift/internal/version.gitCommit=v${finalAttrs.version}"
```

Using `finalAttrs.src.tag` here would break when overriding the `src` with something that doesn't have a `tag` attribute (e.g. a local path).
