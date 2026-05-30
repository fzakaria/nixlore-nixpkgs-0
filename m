From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aionui-web: init at 2.1.5
Date: Sat, 30 May 2026 16:31:17 +0000
Message-ID: <525116.rc3329009091@nixpkgs.nixlore.dev>
In-Reply-To: <525116.patch.377c07ec380b@nixpkgs.nixlore.dev>
References: <525116@nixpkgs.nixlore.dev> <525116.patch.377c07ec380b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525116#discussion_r3329009091
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aionui-web/package.nix b/pkgs/by-name/ai/aionui-web/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/iOfficeAI/AionUi/releases/download/v${finalAttrs.version}/aionui-web-${finalAttrs.version}-linux-x86_64.tar.gz";
> +    hash = "sha256-QPNgXZhprIfYP+phIlLFsyY+PjRctOeAN7kaUAp1PQw=";
> +  };
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [

```suggestion
  nativeBuildInputs = [
```

The derivation is x86_64-linux only so you do not need the condition. Also, `stdenv.isLinux` is hardly used anymore in Nixpkgs.
