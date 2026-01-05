From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 05 Jan 2026 19:04:30 +0000
Message-ID: <477208.rc2662517540@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2662517540
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -418,6 +418,7 @@ lib.extendMkDerivation {
>            optional-dependencies
>            ;
>          updateScript = nix-update-script { };
> +        ${if attrs.stdenv or null != null then "__stdenvPythonCompat" else null} = attrs.stdenv;

Q: why are we explicitly handling nulls here? Would it be ok to instead have:

```nix
${if attrs ? stdenv then "__stdenvPythonCompat" else null} = attrs.stdenv;
```

?
