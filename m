From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 17 Apr 2026 14:46:54 +0000
Message-ID: <503858.rc3101155950@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3101144331@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3101144331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3101155950
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -202,7 +202,7 @@ let
>                };
>              }
>            ];
> -        } "_secret" -> { ".example[1].relevant.secret" = { _secret = "/path/to/secret"; quote = true; }; }
> +        } "_secret" -> { ".example.1.relevant.secret" = { _secret = "/path/to/secret"; quote = true; }; }

Actually, when I try this locally I have  a worse issue:
```
$ echo '{"a": [0, 1, 42]}' | jq '.a[2]'
42
$ echo '{"a": [0, 1, 42]}' | jq '.a.2' 
jq: error: syntax error, unexpected LITERAL, expecting end of file at <top-level>, line 1, column 3:
    .a.2
      ^^
jq: 1 compile error
```
