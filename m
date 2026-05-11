From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:24:25 +0000
Message-ID: <518902.rc3215900000@nixpkgs.nixlore.dev>
In-Reply-To: <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev> <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#discussion_r3215900000
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/deps.json b/pkgs/by-name/fr/freerouting/deps.json
> @@ -92,28 +92,40 @@
>     "pom": "sha256-SiFwxOx95EbWQ6yuwF/ruLxSwM0PX+rZ9Ib3VRGS0R0="
>    },
>    "com/squareup/moshi#moshi-kotlin/1.12.0": {

`deps.json` lists `moshi-kotlin/1.12.0` without a `jar` entry. For typical JVM artifacts, missing `jar` hashes can cause `fetchDeps`/Gradle dependency vendoring to fail if the JAR is requested. Please regenerate `deps.json` using the package’s standard Gradle deps workflow so that all fetched artifacts (jar/module/pom) that Gradle downloads are captured, or confirm this coordinate is intentionally metadata-only and won’t request a JAR.
