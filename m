From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Tue, 21 Oct 2025 07:46:18 +0000
Message-ID: <453985.rc2447081935@nixpkgs.nixlore.dev>
In-Reply-To: <453985.rc2446210468@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev> <453985.rc2446210468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2447081935
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -10,6 +10,14 @@ In order to ensure that the needed packages are generally available without buil
>  
>  Run [`update-pinned.sh`](./update-pinned.sh) to update it.
>  
> +## GitHub Actions specific code
> +
> +Some of the code is specific to GitHub Actions.

Right, changed GitHub Actions to just GitHub.

> Btw note that this also means that code which doesn't interact with GitHub doesn't fall under this policy (e.g. `ci/eval`, `nixpkgs-vet`), and indeed I think it should be the goal to make the code as GitHub-independent as possible.

Absolutely. The intent is to clearly split the github specific code from the forge agnostic code. Let's assume a hypothetical migration to a different forge: In this scenario, one should only need to replace the `ci/github-script` folder, because it is forge specific, but not any of the other things.

At the same time, I believe in both of "make code forge agnostic where possible" *and* "deeply integrate with the current forge". A clear split allows us to do that.
