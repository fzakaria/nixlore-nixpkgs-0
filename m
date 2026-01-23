From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nominal: update packages to latest versions 2026-01-21
Date: Fri, 23 Jan 2026 08:19:18 +0000
Message-ID: <482317.rc2720126869@nixpkgs.nixlore.dev>
In-Reply-To: <482317.patch.b0d741aa19d0@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev> <482317.patch.b0d741aa19d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317#discussion_r2720126869
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +# to ensure compatibility.
> +# nixpkgs-update: no auto update
> +buildPythonPackage rec {
> +  pname = "nominal-streaming";
> +  version = "0.5.8";
> +  pyproject = true;
> +
> +  src = nominal-streaming-src;

```suggestion
# Nominal packages should be updated together
# to ensure compatibility.
# nixpkgs-update: no auto update
buildPythonPackage rec {
  pname = "nominal-streaming";
  version = "0.5.8";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "nominal-io";
    repo = "nominal-streaming";
    tag = "v${version}";
    hash = "sha256-Lp4WziVtqYKpew8VhviKbImhMjXAeIZlxj/uEV9wqdE=";
  };
```

Do we need the `let in` here, as it already uses `rec`?
