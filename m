From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:33:14 +0000
Message-ID: <491912.rc2969946813@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969946813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/xwiki.nix b/nixos/modules/services/web-apps/xwiki.nix
> @@ -0,0 +1,532 @@
> [...]
> +          q "CREATE INDEX xwd_class_xml ON $db.xwikidoc (xwd_class_xml(20))"
> +        fi
> +        if table_exists xwikiattrecyclebin && ! index_exists xwikiattrecyclebin xda_docid1; then
> +          q "CREATE INDEX xda_docid1 ON $db.xwikiattrecyclebin (xda_docid)"
> +        fi
> +        if ! index_exists xwikidoc solr_iterate_all_documents; then
> +          q "CREATE INDEX solr_iterate_all_documents ON $db.xwikidoc (XWD_WEB(500), XWD_NAME(253), XWD_LANGUAGE(5), XWD_VERSION(10))"
> +        fi

Why is this not part of the upstream db init? I don't think we want to maintain this in nixpkgs with migrations etc.
