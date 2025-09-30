From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calceph: init at 4.0.5
Date: Tue, 30 Sep 2025 21:04:53 +0000
Message-ID: <438803.rc2392832724@nixpkgs.nixlore.dev>
In-Reply-To: <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
References: <438803@nixpkgs.nixlore.dev> <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438803#discussion_r2392832724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "calceph";
> +  version = "4.0.5";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.obspm.fr";
> +    owner = "imcce_calceph";
> +    repo = pname;
> +    tag = "${pname}_${builtins.replaceStrings [ "." ] [ "_" ] version}";

```suggestion
    tag = "calceph_${builtins.replaceStrings [ "." ] [ "_" ] version}";
```

see the oname overruse issue
