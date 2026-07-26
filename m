From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gerrit: Make package definition generic and add other supported releases
Date: Sun, 26 Jul 2026 19:00:20 +0000
Message-ID: <475734.rc3653200196@nixpkgs.nixlore.dev>
In-Reply-To: <475734.rc3646336163@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev> <475734.rc3646336163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734#discussion_r3653200196
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerrit/generic.nix b/pkgs/by-name/ge/gerrit/generic.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = gitUpdater {
> +      url = "https://gerrit.googlesource.com/gerrit";
> +      rev-prefix = "v";
> +      allowedVersions = "^${lib.versions.majorMinor finalAttrs.version}.[0-9]+$";
> +    };

Sorry, I've just marked it as a draft. I thought it's good enough to mark it as ready for review and also to get some eyes on this issue.
