From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport staging-25.05] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 21 Oct 2025 15:19:38 +0000
Message-ID: <454228.rc2448741154@nixpkgs.nixlore.dev>
In-Reply-To: <454228.patch.6cd9783fb265@nixpkgs.nixlore.dev>
References: <454228@nixpkgs.nixlore.dev> <454228.patch.6cd9783fb265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454228#discussion_r2448741154
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -17,6 +17,11 @@
>  
>  - Create the first release note entry in this section!
>  
> +- `meta.mainProgram`: Changing this `meta` entry can lead to a package rebuild due to being used to determine the `NIX_MAIN_PROGRAM` environment variable.
> +
> +- `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.

As you can see here, this is a breaking change, and therefore not suitable for backport.
