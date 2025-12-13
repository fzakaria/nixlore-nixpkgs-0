From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Sat, 13 Dec 2025 22:34:17 +0000
Message-ID: <448026.rc2616569601@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2616569601
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,153 @@
> [...]
> +            --index ${cfg.homePageTemplate} \
> +            --listen ${cfg.listenAddress} \
> +            --members ${
> +              pkgs.writeText "list.txt" (
> +                lib.concatMapStrings (member: member.username + " " + member.site + "\n") cfg.members
> +              )
> +            }
> +        '';

The ExecStart command should be simplified for readability. Currently, the command is split across multiple lines with escaped newlines, which makes it harder to maintain. Consider using a wrapper script or systemd's LoadCredential feature for passing the members file, or at minimum ensure consistent indentation of the command arguments.
