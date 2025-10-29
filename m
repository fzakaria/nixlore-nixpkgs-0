From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Wed, 29 Oct 2025 20:47:50 +0000
Message-ID: <456510.rc2475408018@nixpkgs.nixlore.dev>
In-Reply-To: <456510.patch.4390bef5c5ee@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev> <456510.patch.4390bef5c5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#discussion_r2475408018
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -106,6 +116,10 @@
>  
>  - `cudaPackages.cudatoolkit-legacy-runfile` has been removed.
>  
> +- `_cuda.lib.getRedistSystem` had an API change to accommodate a new dependency on CUDA version.
> +
> +- Many members of the CUDA package set are now marked as broken if [`config.cudaSupport`](https://nixos.org/manual/nixpkgs/stable/#opt-cudaSupport) is not set. This change was made to prevent the common mistake of using CUDA tooling to build a CUDA application but forgetting to enable [`config.cudaSupport`](https://nixos.org/manual/nixpkgs/stable/#opt-cudaSupport), resulting in an application which supports CUDA and dependencies which do not.

```suggestion
- CUDA without global `config.cudaSupport` is no longer supported, cf. the ["Highlights"](#sec-nixpkgs-release-25.11-highlights) section.
```
