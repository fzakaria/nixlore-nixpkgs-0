From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashd: init at v0.2.3
Date: Thu, 13 Aug 2026 17:36:04 +0000
Message-ID: <552110.rc3777667499@nixpkgs.nixlore.dev>
In-Reply-To: <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
References: <552110@nixpkgs.nixlore.dev> <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552110#discussion_r3777667499
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashd/package.nix b/pkgs/by-name/ba/bashd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "bashd";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-KTfoOEdgPWVe/1HQnBsTOzhZDK1DP5NRiJewTh+DGmg=";
> +  };
> +
> +  vendorHash = "sha256-B4szacVckxUeF0xndHX3T6FnGTF0BkGo9k8uZUWURVM=";
> +
> +  nativeInstallCheckInputs = [

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [
```
Unless this is a Go specific thing, we'll need this to make it actually check the version.
