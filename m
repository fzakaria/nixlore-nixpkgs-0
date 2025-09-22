From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Mon, 22 Sep 2025 07:23:16 +0000
Message-ID: <442479.rc2366956047@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#discussion_r2366956047
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
> @@ -17,12 +17,16 @@ index 01e006f9..14762146 100644
> [...]
>  +if "NIX_ATTRS_JSON_FILE" in os.environ:
>  +    with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
>  +        NIX_ATTRS = json.load(f)
>  +else:
> -+    NIX_ATTRS = { "cmakeFlags": os.environ.get("cmakeFlags", "").split() }
> ++    _nl = os.environ.get("CMAKE_FLAGS_NL")
> ++    _cmf = [ln for ln in _nl.splitlines() if ln] if _nl else shlex.split(os.environ.get("cmakeFlags", ""))
> ++    NIX_ATTRS = { "cmakeFlags": _cmf }

For instance, this list will be missing flags that we statically put to `cmakeFlags` in our calls to `mkDerivation` - one example of de-synchronization between `cmakeFlags`-the environment variable, `cmakeFlags`-the list, and `cmakeFlagsArray`
