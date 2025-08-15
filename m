From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Fri, 15 Aug 2025 21:32:03 +0000
Message-ID: <433178.rc2279923230@nixpkgs.nixlore.dev>
In-Reply-To: <433178.rc2279652501@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.rc2279652501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2279923230
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
> @@ -0,0 +1,22 @@
> [...]
> +-]
> +-dependencies = [
> +-
> +-]
> ++authors = [{ name = "Taras Glek" }]
> ++license = "MIT"
> ++dependencies = []
> +

In this case, it'd probably be simpler to use [`substitute`](https://nixos.org/manual/nixpkgs/unstable/#fun-substitute) within the patch phase's `postPatch` hook, instead of using a full blown patch file:

```nix
postPatch = ''
  substituteInPlace pyproject.toml \
    --replace-fail '{text = "MIT"}' '"MIT"'
'';
```
