From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:24:25 +0000
Message-ID: <518902.rc3215900004@nixpkgs.nixlore.dev>
In-Reply-To: <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev> <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#discussion_r3215900004
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
> @@ -92,28 +92,40 @@
> [...]
>     "pom": "sha256-MXodP7cFQDG/6QzKibECSQH9m5/MqZFmws54U7X8e9k="
>    },
> +  "com/squareup/okhttp3#okhttp-jvm/5.1.0": {
> +   "jar": "sha256-pqrH8V08LDy9Kvfs9W+XQHFkpgSy24eVKZUOMc6mmbI=",
> +   "module": "sha256-sulz7WEYTDMNpU5+YuW6STQLZkh1x8PiLfjvSWB8TXA=",
> +   "pom": "sha256-aNCp1oSYz/jQM+gJUKihDamZiE6Y07RMiNDpsAUd4nA="
> +  },
>    "com/squareup/okhttp3#okhttp/4.12.0": {

`okhttp/4.12.0` is recorded without a `jar` hash. If Gradle resolves this artifact on the runtime/compile classpath (common for OkHttp 4.x), the vendoring step can fail due to the missing JAR checksum. Recommend regenerating the dependency lock (`deps.json`) to ensure all downloaded artifacts are included.
