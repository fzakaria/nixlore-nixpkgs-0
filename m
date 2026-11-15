From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: 3.0.11 -> 4.0.3
Date: Sun, 15 Nov 2026 04:49:09 +0000
Message-ID: <587986.rc4577062743@nixpkgs.nixlore.dev>
In-Reply-To: <587986.rc4575421264@nixpkgs.nixlore.dev>
References: <587986@nixpkgs.nixlore.dev> <587986.rc4575421264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587986#discussion_r4577062743
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -94,6 +97,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      ]
>      ++ runtimeExecDeps;
>  
> +  # The upstream GUI test suite aborts in the Nix build sandbox.
> +  doCheck = false;

I got the GUI tests passing over in https://github.com/NixOS/nixpkgs/pull/588469.

@evanwporter, sorry for the duplicate PR and duplicate work. I did most of the investigation a few days ago before going camping and just got back online. I had put a good amount of effort into the work, and wanted to share it. I think there's some merit to the work I did, which in addition to getting the tests passing also drops some now-unneeded deps, and some other misc cleanup.
