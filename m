From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:15:38 +0000
Message-ID: <491912.rc2969915547@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969915547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/xwiki.nix b/nixos/modules/services/web-apps/xwiki.nix
> @@ -0,0 +1,532 @@
> [...]
> +      {
> +        assertion = !db.createDatabase || db.type != "hsqldb";
> +        message = "services.xwiki.database.createDatabase is not supported for the embedded HSQLDB backend.";
> +      }
> +      {
> +        assertion = !db.createDatabase || db.user == "xwiki";
> +        message = "services.xwiki.database.user must be \"xwiki\" when services.xwiki.database.createDatabase is set.";
> +      }

I would instead set user with normal priority.
