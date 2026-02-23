From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Mon, 23 Feb 2026 08:47:24 +0000
Message-ID: <447426.rc2839667403@nixpkgs.nixlore.dev>
In-Reply-To: <447426.rc2838512022@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.rc2838512022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2839667403
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -83,42 +98,59 @@ in
> [...]
> -        RemainAfterExit = true;
> +      # Service executed after resuming from suspend/hibernate
> +      post-resume = {
> +        description = "Post-Resume Actions";
> +        # Pulled in by post-resume.service above
> +        after = [ "sleep.target" ];
> +        script = ''
> +          /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target

The `post-resume.service` and `post-resume.target` are both entirely unchanged in this patch.
That being said, in my testing a loop does not occur.
Any potential changes or improvements to post-resume actions are outside the scope of this PR.
