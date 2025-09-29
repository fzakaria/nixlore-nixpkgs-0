From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check: don't check github api for owners file
Date: Mon, 29 Sep 2025 06:44:54 +0000
Message-ID: <446937.rc2386864768@nixpkgs.nixlore.dev>
In-Reply-To: <446937.rc2386455752@nixpkgs.nixlore.dev>
References: <446937@nixpkgs.nixlore.dev> <446937.rc2386455752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446937#discussion_r2386864768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -221,7 +221,6 @@ module.exports = async ({ github, context, core, dry }) => {
>  
>      const touched = []
>      if (files.includes('ci/pinned.json')) touched.push('pinned')
> -    if (files.includes('ci/OWNERS')) touched.push('owners')

It was only used for `ownersCanFail: ${{ !contains(fromJSON(needs.prepare.outputs.touched), 'owners') }}`, which was removed, too.
