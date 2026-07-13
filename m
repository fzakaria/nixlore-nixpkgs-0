From: "IamSmeagol" <IamSmeagol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Mon, 13 Jul 2026 19:34:04 +0000
Message-ID: <541251.rc3573580072@nixpkgs.nixlore.dev>
In-Reply-To: <541251.rc3569686932@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.rc3569686932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3573580072
X-GitHub-Login: IamSmeagol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -76,18 +84,30 @@ def fetch_latest_version_builds(self):
> [...]
> +            # check that we've got a good response
> +            try:
> +                response.raise_for_status()
> +
> +            except requests.exceptions.HTTPError as e:
> +                print(e)
> +                return
> +            version.hash = response.json()["downloads"]["server:default"]["checksums"]["sha256"]

Thanks for fixing this. I didn't realize that they were using different bases
