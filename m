From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Sun, 16 Aug 2026 18:57:10 +0000
Message-ID: <532586.rc3792575235@nixpkgs.nixlore.dev>
In-Reply-To: <532586.rc3789677822@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.rc3789677822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3792575235
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
> @@ -0,0 +1,581 @@
> [...]
> +            description = "Target for all Sure services";
> +            wantedBy = [ "multi-user.target" ];
> +            after = [ "network.target" ];
> +          };
> +
> +          services.sure-init-credentials = lib.mkIf needsGenCredentialsUnit {
> +            script = ''
> +              umask 077

That makes total sense, updated! 
And thank you for the thorough review 🙏

After the refactor, the tests are passing, and @74k1 confirmed that it's working for him as well.
