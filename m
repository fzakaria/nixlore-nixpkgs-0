From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Mon, 19 Jan 2026 00:32:45 +0000
Message-ID: <432111.rc2702906408@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#discussion_r2702906408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -79,6 +81,11 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
>  
>  - support for `ecryptfs` in nixpkgs has been removed.
>  
> +- By default, `$XDG_CACHE_HOME`, `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, and `$XDG_STATE_HOME` environment variables are now set to the values that should be used as a fallback if the variables are not set, as per [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
> +  Theoretically, this should have no effect on compliant applications, but some applications only comply when they see those variables set, and otherwise just spam into the `$HOME` directory.
> +  This is wrong, but, hopefully, those applications at least know to not ignore their old files/directories in `$HOME` if those already exist.

I am sorry, but I am pretty sure that this will blow up and will make people think that they lost their application data. I am somewhat sure that other distros didn't do that when I back then used them, and I am somewhat sure that was for a reason.

We should not merge this as is, knowing that some amount of applications will not handle this well at all, while having very little need doing the change. This PR is not security relevant or solving a major issue that is holding us back.
