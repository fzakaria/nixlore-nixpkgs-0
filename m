From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Wed, 29 Oct 2025 18:27:37 +0000
Message-ID: <456510.rc2474597517@nixpkgs.nixlore.dev>
In-Reply-To: <456510.rc2474354357@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev> <456510.rc2474354357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#discussion_r2474597517
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -16,6 +16,16 @@
>    If a newer C++ library feature is not available on the default deployment target, you will need to increase the deployment target.
>    See the Darwin platform documentation for more details.
>  
> +- A great number of changes to CUDA packaging:
> +  - CUDA 13 is now available.
> +  - Creation of CUDA package sets has been rewritten to remove module system evaluation.

Modules can always come back -- when there's a need for them :)

Building directly from the manifests cleans up and simplifies a lot of the logic, at the expense of essentially removing all validation of manifest structure.

`buildRedist` is essentially an updated version of the builder from `generic`, just with more checks and a healthy dose of offloading of various stages to a build script.

The multiplexing logic is gone entirely -- arguably it was a mistake to allow multiple versions of a single CUDA package within the package set.
