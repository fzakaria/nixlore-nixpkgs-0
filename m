From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: 2.9.1-unstable-2026-10-10 -> _2.9.1-unstable-2026-10-10
Date: Mon, 19 Oct 2026 15:44:18 +0000
Message-ID: <575859.rc4315845565@nixpkgs.nixlore.dev>
In-Reply-To: <575859.rc4313027049@nixpkgs.nixlore.dev>
References: <575859@nixpkgs.nixlore.dev> <575859.rc4313027049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575859#discussion_r4315845565
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -46,7 +46,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "far2l";
> -  version = "2.9.1-unstable-2026-10-10";
> +  version = "_2.9.1-unstable-2026-10-10";

I already replied to your Matrix message, but I'm sending it here as well since it might be useful to someone in the future. Try fixing the updateScript with a regex like this example:

```
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--version=branch=master"
    "--version-regex=v_(.*)"
  ];
};
```
