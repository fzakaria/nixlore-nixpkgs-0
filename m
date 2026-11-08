From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphhopper: make the dependencies more stable to avoid constant hash changes
Date: Sun, 08 Nov 2026 11:55:34 +0000
Message-ID: <581051.rc4506117376@nixpkgs.nixlore.dev>
In-Reply-To: <581051.rc4431571355@nixpkgs.nixlore.dev>
References: <581051@nixpkgs.nixlore.dev> <581051.rc4431571355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581051#discussion_r4506117376
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/version.toml b/pkgs/by-name/gr/graphhopper/version.toml
> @@ -5,4 +5,4 @@ mapsBundle = "0.0.0-f171bcf55e447bf494348dd274cd377b73c951f6"
>  [hash]
>  src = "sha256-On4ovNr5MRRafpkhrpcKxRUgs5AwdtD5BD7AmC+iTj0="
>  mapsBundle = "sha256-ehwWBIuYBwXu7W7uHYYuGl0lS4s6Tm5c4BfKPkY+w0A="
> -mvnDeps = "sha256-dCqPqB6UTrJQyYJk/NvamD6sGK7sNeJ3FkGWxSKcBAk="
> +mvnDeps = "sha256-tTJZ88vYPp1U35FClpKXB0WcwXF6N2/Wm5xRlZu0EiQ="

After diffing two build, 2 things seems to differ from the "dependencies" derivation:

- the content of `.m2/.meta/prefixes-central.txt` (and maybe the whole `.m2/.meta`). I think I can delete this one
- the content of all the `maven-metadata-central.xml`, which can be found in all the dependencies present in `org/webjars/` (apparently when a new version of those webjars is published) and in `de/qaware/maven/go-offline-maven-plugin`. It seems I can't simply delete those because they are used during the build.

I'm still investigating about those to see if we can mitigate the number of updates (and thus hash changes). I'm not very familiar with this ecosystem yet, so if anyone has some ideas, I'd be grateful!
