From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtui: init at 2.12.2
Date: Wed, 18 Mar 2026 19:27:17 +0000
Message-ID: <501111.rc2955741344@nixpkgs.nixlore.dev>
In-Reply-To: <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
References: <501111@nixpkgs.nixlore.dev> <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501111#discussion_r2955741344
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtui/package.nix b/pkgs/by-name/su/subtui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  vendorHash = "sha256-LSEp0NaNsdnpDZTDUvpK5L7yPlqt3/W4jI9OOnvo7Lc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=v${finalAttrs.version}"
> +    "-X main.Commit=${finalAttrs.src.rev}"

Since this uses:
```go
var (
	version = "dev"
	commit  = "none"
)
```
it should be the following:

```suggestion
    "-X main.version=v${finalAttrs.version}"
    "-X main.commit=${finalAttrs.src.rev}"
```
