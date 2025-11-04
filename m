From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 04 Nov 2025 12:26:28 +0000
Message-ID: <434721.rc2490329021@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2490329021
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -84,10 +118,10 @@ buildNpmPackage {
>      owner = "cryptpad";
>      repo = "cryptpad";
>      rev = version;
> -    hash = "sha256-NxkVMsfLzdzifdn+f0C6mBJGd1oLwcMTAIXv+gBG7rI=";
> +    hash = "sha256-R8Oonrnb1tqvl1zTkWv5Xv/f8bFtUljD6X/re72IvsU=";

Because Darwin is not case-sensitive, it considers `funding.json` and `FUNDING.json` as the same file, thus producing a different hash than Linux.

```suggestion
    hash = "sha256-9eZFPM1aqV9cLGBOJBR5I82N7982boNz86gJbfhQzQE=";

    # case-insensitivity on darwin results in a different hash
    postFetch = ''
      mv $out/FUNDING.json $out/FUNDING-2.json
    '';
```
