From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 09:15:50 +0000
Message-ID: <453928.rc2447419091@nixpkgs.nixlore.dev>
In-Reply-To: <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447419091
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -138,7 +138,7 @@ def update_plugins():
>              "updateUrl": update_url,
>              "pname": pname,
>              "version": e["version"],
> -            "description": e["description"],
> +            "description": e["description"].rstrip("."),

**note**:	

```console
> curl --silent https://plugins.dprint.dev/info.json | jq '.latest | .[] | .description'
"TypeScript/JavaScript code formatter."
"JSON/JSONC code formatter."
"Markdown code formatter."
"TOML code formatter."
"Dockerfile code formatter."
"Biome (JS/TS) wrapper plugin."
"Ruff (Python) wrapper plugin."
"Jupyter notebook code block formatter."
"CSS, SCSS, Sass and Less formatter."
"HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter."
"YAML formatter."
"GraphQL formatter."
```
