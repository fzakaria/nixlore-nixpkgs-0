From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 20 Apr 2026 17:34:41 +0000
Message-ID: <503858.rc3112539022@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3112539022
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/replace-secret/replace-secret.py b/pkgs/by-name/re/replace-secret/replace-secret.py
> @@ -17,11 +18,16 @@
>  parser.add_argument("string_to_replace", help="the string to replace")
>  parser.add_argument("secret_file", help="the file containing the secret")
>  parser.add_argument("file", help="the file to perform the replacement on")
> +parser.add_argument("--quote", help="whether to quote and escape the secret", default=False, action=BooleanOptionalAction)
> +parser.add_argument("--escape_style", help="the escaping scheme used when quoting is used", default='json')

should we have this as some enum thing to prevent accidental typos?
