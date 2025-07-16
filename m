From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: disable structuredAttrs
Date: Wed, 16 Jul 2025 12:17:28 +0000
Message-ID: <425561.c3078318775@nixpkgs.nixlore.dev>
In-Reply-To: <425561@nixpkgs.nixlore.dev>
References: <425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425561#issuecomment-3078318775
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swapping the outputs doesn't solve the issue... The outputs **array** is converted by Nix to a **dictionary** ( :weary:  )

```
[ "out" "jre" ] -> {"jre":"/nix/store/...","out":"/nix/store/..."}
[ "jre" "out" ] -> {"jre":"/nix/store/...","out":"/nix/store/..."}
```

You can confirm this with `nix develop .#jdk8` and then `cat $NIX_ATTRS_JSON_FILE` or `cat $NIX_ATTRS_SH_FILE`
