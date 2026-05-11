From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:24:25 +0000
Message-ID: <518902.rc3215900011@nixpkgs.nixlore.dev>
In-Reply-To: <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev> <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#discussion_r3215900011
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
> @@ -289,21 +299,24 @@
> [...]
>    },
>    "org/slf4j#jcl-over-slf4j/1.7.32": {
>     "jar": "sha256-YPO9pZIuORKInMoTEdGyJ3U2EL9gy05ekU6LLqoDJrQ=",
>     "pom": "sha256-XxjqwsVFj/zEAkFWEMO3jkmQAhaL+OyP4u/h3lBqJ1Y="
>    },
> +  "org/slf4j#slf4j-api/1.7.36": {
> +   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
> +  },

`slf4j-api/1.7.36` is usually a JAR-bearing artifact, but this entry only includes a POM hash. If anything in the dependency graph still pulls SLF4J 1.7.x at runtime/compile time, this can break dependency vendoring. Please regenerate `deps.json` (or otherwise ensure the JAR hash is present when required).
