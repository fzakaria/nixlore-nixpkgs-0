From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 11:04:40 +0000
Message-ID: <503858.rc3000357193@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3000357193
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/replace-secret/replace-secret.py b/pkgs/by-name/re/replace-secret/replace-secret.py
> @@ -17,11 +17,15 @@
> [...]
> +parser.add_argument("--quote-char", help="the char with which to quote the secret", default='"')
>  args = parser.parse_args()
>  
>  with open(args.secret_file) as sf, open(args.file, 'r+') as f:
>      old = f.read()
>      secret = sf.read().strip("\n")
> +    if args.quote:
> +        secret = args.quote_char + secret + args.quote_char

Once again, escaping?
