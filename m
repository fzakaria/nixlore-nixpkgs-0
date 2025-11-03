From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Mon, 03 Nov 2025 11:35:44 +0000
Message-ID: <455551.rc2486175547@nixpkgs.nixlore.dev>
In-Reply-To: <455551.rc2486015976@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.rc2486015976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2486175547
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
> @@ -31,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "darbyjohnston";
>      repo = "feather-tk";
>      tag = finalAttrs.version;
> -    fetchSubmodules = true;
>      hash = "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw=";

The hash hasn’t changed because there are actually no submodules. Hope this helps resolve your question.

```nix
> nix shell nixpkgs#nix-prefetch-github

> nix-prefetch-github darbyjohnston feather-tk --rev 0.4.0 --fetch-submodules
{
    "owner": "darbyjohnston",
    "repo": "feather-tk",
    "rev": "e6c3eae00e99e76ecabd7a2acf4baa6e0a352ee9",
    "hash": "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw=",
    "fetchSubmodules": true
}

> nix-prefetch-github darbyjohnston feather-tk --rev 0.4.0 --no-fetch-submodules
{
    "owner": "darbyjohnston",
    "repo": "feather-tk",
    "rev": "e6c3eae00e99e76ecabd7a2acf4baa6e0a352ee9",
    "hash": "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw="
}
```
