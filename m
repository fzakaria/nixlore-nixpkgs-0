From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] policycoreutils: fix CVE-2026-19079
Date: Fri, 18 Sep 2026 03:57:42 +0000
Message-ID: <564430.rc4043677175@nixpkgs.nixlore.dev>
In-Reply-To: <564430.patch.97caf07e9999@nixpkgs.nixlore.dev>
References: <564430@nixpkgs.nixlore.dev> <564430.patch.97caf07e9999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564430#discussion_r4043677175
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/policycoreutils/package.nix b/pkgs/by-name/po/policycoreutils/package.nix
> @@ -20,6 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-BU5B7AOXMaXua3l6jguNbjRu4dCpusLyUttIwj+aixs=";
>    };
>  
> +  patches = [
> +    # https://nvd.nist.gov/vuln/detail/CVE-2026-19079
> +    (fetchpatch {
> +      name = "policycoreutils-drop-tmp-cleanup";

```suggestion
      name = "CVE-2026-19079.patch";
```

Usually `name` is the CVE ID + `.patch`.
