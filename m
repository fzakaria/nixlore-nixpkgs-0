From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gerrit: Make package definition generic and add other supported releases
Date: Fri, 24 Jul 2026 15:10:21 +0000
Message-ID: <475734.rc3646336163@nixpkgs.nixlore.dev>
In-Reply-To: <475734.patch.08eac1bc2b23@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev> <475734.patch.08eac1bc2b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734#discussion_r3646336163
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

Even if the allowed versions are detected correctly, the updater script tries to patch generic.nix instead of e.g. 3_12.nix. Any ideas on how to fix that?
