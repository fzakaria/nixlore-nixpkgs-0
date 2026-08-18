From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check: check github-script types
Date: Tue, 18 Aug 2026 22:22:12 +0000
Message-ID: <554075.rc3808440223@nixpkgs.nixlore.dev>
In-Reply-To: <554075.patch.e27ea4e33d8d@nixpkgs.nixlore.dev>
References: <554075@nixpkgs.nixlore.dev> <554075.patch.e27ea4e33d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554075#discussion_r3808440223
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -134,6 +134,35 @@ jobs:
> [...]
> +      - name: Install dependencies to trusted/
> +        run: |
> +          npm ci --package-lock-only=false
> +          echo "$PWD/node_modules/.bin" >> "$GITHUB_PATH"
> +        working-directory: nixpkgs/trusted/ci/github-script
> +
> +      - name: Link trusted/ dependencies to untrusted/
> +        run: ln -s "$PWD/trusted/ci/github-script/node_modules" untrusted/ci/github-script/node_modules

> use absolute path?

Yeah, `ln -s` doesn't resolve target paths. If you create a symlink with a relative target, you can move that link around and it'll resolve differently depending on where you put it.

In this case, if you wanted a relative path you'd need `ln -s ../../../trusted/ci/github-script`
