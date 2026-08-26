From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: 5.1.0 -> 5.1.1
Date: Wed, 26 Aug 2026 20:36:32 +0000
Message-ID: <556039.rc3866526338@nixpkgs.nixlore.dev>
In-Reply-To: <556039.rc3865522587@nixpkgs.nixlore.dev>
References: <556039@nixpkgs.nixlore.dev> <556039.rc3865522587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556039#discussion_r3866526338
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -42,7 +42,9 @@ python3Packages.buildPythonApplication rec {
>      '';
>  
>    patches = [
> -    ./Port-to-paramiko-4.x.patch
> +    ./Port-to-paramiko-5.x.patch
> +    ./Fix-urllib-cafile.patch
> +    ./Fix-Python-SyntaxWarnings.patch

Hi @pbsds ! Indeed, I should document this a bit better to explain what is happening behind these patches.

I 100% feel you that it's getting a bit overwhelming with so many changes to the original code. The main issue I found is that the dependency versions currently in nixpkgs (like Paramiko 5.x and Python 3.12+) are much newer than the ones RCU officially targets.

I'm definitely open to sending these patches upstream to hint that they might want to support more up-to-date dependencies! For the nixpkgs side, I just continued the patch approach that a previous maintainer started (which I really appreciate!), and updated it to fix the latest breakages.

Since I haven't done this kind of documentation before, I assume you mean leaving some explanatory comments directly in the package.nix file right above the patches list, right? If so, what do you think of adding something like this?

```nix
# RCU officially targets older dependency versions. We apply these patches
# to keep the application working securely with the modern nixpkgs environment:
# - Port-to-paramiko-5.x.patch: RCU vendors an old `transport.py` from paramiko.
#   This patch removes references to GSSAPI and SHA-1 Key Exchanges that were dropped in paramiko 5.0.0.
# - Fix-urllib-cafile.patch: Replaces the `cafile` kwarg in urllib (removed in Python 3.10) with an ssl context to fix the updater.
# - Fix-Python-SyntaxWarnings.patch: Converts regex strings with invalid escapes to raw strings to fix Python 3.12+ warnings.
```

Let me know if this looks good or if you'd prefer it documented differently! I just don't want to leave this latest RCU version hanging broken on just a version bump, as surely there is someone out there needing this.

Thanks for the review! :)
