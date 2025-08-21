From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 19:31:28 +0000
Message-ID: <435547.rc2291953947@nixpkgs.nixlore.dev>
In-Reply-To: <435547.rc2291787263@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.rc2291787263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2291953947
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,70 @@
> +name: Test
> +
> +on:
> +  pull_request:

Nope, this is the core change here - we can't use this paths feature, because then these jobs *won't go away* after changing the branch. That's exactly the problem this solves.
