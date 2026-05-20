From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tfenv: fix darwin `ggrep` lookup and writable config dir
Date: Wed, 20 May 2026 16:50:33 +0000
Message-ID: <521878.rc3275658600@nixpkgs.nixlore.dev>
In-Reply-To: <521878.patch.f412499a6259@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev> <521878.patch.f412499a6259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878#discussion_r3275658600
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
> @@ -4,14 +4,28 @@
>    fetchFromGitHub,
>    makeWrapper,
>    nix-update-script,
> -  unzip,
> +  testers,
> +  tfenv,

I was actually wondering what's better for the passthrough tests, having `callPackage` resolve it as is, or going something down this line:

```nix
passthru.tests.version = testers.testVersion {
  package = finalAttrs.finalPackage;
};
```

I've seen both approaches, but I didn't find official guidance what's more modern or preferred.
