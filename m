From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octobot: init at 2.1.1
Date: Fri, 03 Apr 2026 08:47:30 +0000
Message-ID: <506114.rc3032041794@nixpkgs.nixlore.dev>
In-Reply-To: <506114.r4054884422@nixpkgs.nixlore.dev>
References: <506114@nixpkgs.nixlore.dev> <506114.r4054884422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506114#discussion_r3032041794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "octobot";
> +  version = "2.1.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Drakkar-Software/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_linux_${archConfig.arch}";
> +    sha256 = archConfig.sha256;

```suggestion
    inherit (archConfig) sha256;
```
