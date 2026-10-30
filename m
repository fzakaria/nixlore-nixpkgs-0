From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Fri, 30 Oct 2026 22:09:09 +0000
Message-ID: <563759.rc4428905528@nixpkgs.nixlore.dev>
In-Reply-To: <563759.rc4419453039@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev> <563759.rc4419453039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#discussion_r4428905528
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-mcp/package.nix b/pkgs/by-name/zo/zotero-mcp/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "54yyyu";
> +    repo = "zotero-mcp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-X4IfIVTp2DWCB5oCzgq8SCHUYjqOQEePq46RPKaQYyw=";
> +  };

Hm, the docs don't really say that but this is enough (we should be covered by https://github.com/NixOS/nixpkgs/blob/3c404f15212c2e1cecf2c4bf6d367bc2f0f939e2/pkgs/by-name/in/installAgentSkills/setup-hook.sh#L78-L80), doing `installSkill docs/skills/annotate-paper` complaints with
```
ERROR: installSkill: error: /nix/store/<hash>-zotero-mcp-server-0.15.1/share/skills/zotero-mcp-server/annotate-paper already exists
```
