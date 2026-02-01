From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Sun, 01 Feb 2026 19:15:49 +0000
Message-ID: <484374.rc2751836991@nixpkgs.nixlore.dev>
In-Reply-To: <484374.rc2751581512@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev> <484374.rc2751581512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#discussion_r2751836991
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -876,13 +876,17 @@ in
>  
>              secret_key = mkOption {
>                description = ''
> -                Secret key used for signing. Please note that the contents of this option
> +                Secret key used for signing. Set this to a unique, random string in production.
> +                If you change it later you may need to re-encode secrets.

(regarding `re-encode` vs `re-encrypt` specifically, I don't know; the upstream documentation is very sparse about this and I didn't dive into the implementation. We can guess upstream's intent here, but I think the message "changing secrets may require followup action" is well-communicated either way.)
