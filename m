From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 18 Apr 2026 11:46:17 +0000
Message-ID: <506700.rc3105094494@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3071021655@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3071021655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3105094494
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1785,6 +1795,7 @@ with pkgs;
>      texliveSmall
>      texliveTeTeX
>      ;
> +  texliveFullWithDocs = texliveFull.overrideAttrs { withDocs = true; };

Took me a second to remember where I heard about this... here and following comments about adding an environment 'with docs'
https://github.com/NixOS/nixpkgs/issues/367072#issuecomment-2563656870
I have this vague memory that texlivePackages is intentionally skipped by Hydra because of those job scheduling issues.

(I am still waiting for the new buildEnv to hit master. I'll turn this PR into a draft until I can rebase.)
