From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.12.0 -> 1.2.0
Date: Tue, 16 Dec 2025 16:20:42 +0000
Message-ID: <471328.rc2623932929@nixpkgs.nixlore.dev>
In-Reply-To: <471328.patch.2873fc1621b4@nixpkgs.nixlore.dev>
References: <471328@nixpkgs.nixlore.dev> <471328.patch.2873fc1621b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471328#discussion_r2623932929
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -1,26 +1,40 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-5NBOsklCAGDRPSdkglCDgkXQp2aeo2g0EcqecsLJT6o=";
>    };
>  
> -  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
> +  vendorHash = "sha256-WqIAE5j3pqyGg5fdA75h9r40QB/lLQO7lgJyI3P7Jgk=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
```
