From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:12:28 +0000
Message-ID: <491912.rc2969910279@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969910279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/xwiki.nix b/nixos/modules/services/web-apps/xwiki.nix
> @@ -0,0 +1,532 @@
> [...]
> +    lib.replaceStrings [ "&" "<" ">" "\"" "'" ] [ "&amp;" "&lt;" "&gt;" "&quot;" "&apos;" ] value;
> +  dbPassword = if db.passwordFile != null then "__XWIKI_DB_PASSWORD__" else db.password;
> +  jdbcUrl =
> +    if db.type == "hsqldb" then
> +      "jdbc:hsqldb:file:${cfg.stateDir}/database/${db.name}_db;shutdown=true"
> +    else if db.type == "mariadb" then
> +      if db.socket != null then
> +        "jdbc:mariadb://localhost/${db.name}?localSocket=${toString db.socket}"

```suggestion
        "jdbc:mariadb://localhost/${db.name}?localSocket=${db.socket}"
```
