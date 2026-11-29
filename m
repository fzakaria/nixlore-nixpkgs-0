From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Sun, 29 Nov 2026 18:48:52 +0000
Message-ID: <592601.rc4732681507@nixpkgs.nixlore.dev>
In-Reply-To: <592601.patch.3edb1362b992@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev> <592601.patch.3edb1362b992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#discussion_r4732681507
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-core/default.nix b/pkgs/development/python-modules/datalad-core/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  git,
> +  git-annex,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "datalad-core";
> +  version = "0.3.0";

```suggestion
  version = "0.3.0-unstable-2026-07-20";
```

Since it's untagged, I'd treat it as an unstable build (despite pypi having an 0.3.0 release). Alternately, you could pull this from PyPi.
