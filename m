From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:06 +0000
Message-ID: <487045.rc2766015866@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.475e36b859c4@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.475e36b859c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015866
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/sources.json b/pkgs/by-name/mi/millennium/sources.json
> @@ -0,0 +1,98 @@
> [...]
> +        "repo": "LuaJIT",
> +        "rev": "v2.1",
> +        "hash" : "sha256-oYD86MqmlJpiCuEs4LwVtxvarPtz1RPWm8nJqNE0sBs="
> +    },
> +    "luajson-src" : {
> +        "owner": "SteamClientHomebrew",
> +        "repo": "LuaJSON",
> +        "rev": "master",

Using 'master' and 'main' as revision values pins the build to moving targets rather than specific commits or version tags. This violates reproducibility principles as the content at these branch names can change over time. Consider using specific commit hashes or version tags instead. For example, 'luajson-src' uses 'master' (line 23) and 'incbin-src' uses 'main' (line 77).
```suggestion
        "rev": "f2d9e2c8b1b9b6c0e3e2d9fa9e5c45a1b2c3d4e",
```
