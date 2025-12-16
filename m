From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: Add NOTE to `securityNonceFile`
Date: Tue, 16 Dec 2025 12:42:26 +0000
Message-ID: <471335.rc2623135809@nixpkgs.nixlore.dev>
In-Reply-To: <471335.patch.0f9e4925bd30@nixpkgs.nixlore.dev>
References: <471335@nixpkgs.nixlore.dev> <471335.patch.0f9e4925bd30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471335#discussion_r2623135809
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -34,6 +34,8 @@ in
>          This file must be readable both by nginx and by the onlyoffice
>          documentserver. Since nginx is added to the onlyoffice group,
>          you may want to make the file readable to the onlyoffice group.
> +
> +        NOTE: The secret must not contain `$` characters, as they will be interpreted as variables by nginx.

Thanks for taking the initiative to improve the documentation!

https://stackoverflow.com/questions/57466554/how-do-i-escape-in-nginx-variables 🤯 

Perhaps even clearer would be something like: "The file must be valid nginx configuration file format syntax. This means it is best to avoid `$` characters in your secret."
