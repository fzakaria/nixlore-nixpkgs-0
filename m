From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Tue, 21 Oct 2025 07:53:12 +0000
Message-ID: <453985.c3425260847@nixpkgs.nixlore.dev>
In-Reply-To: <453985@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#issuecomment-3425260847
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My main argument against this is really that everybody is already familiar with bash just because it's so prevalent in Nixpkgs. So requiring JS instead makes it much harder for people to contribute.

I extended the commit message reasoning / PR body with some new points, one of them addressing this as well. I don't think that's actually true. A lot of people are familiar with bash to write builder. Few people, if any, are familiar with writing *safe* Bash code for CI purposes. Also, it's not only Bash, you need to do a lot of `jq` wrangling, too.

Requiring JS does not make it harder to contribute, I believe. Initially, it is a hurdle to take, *especially* for someone like you, who is one of the few contributors actually having experience with writing CI in Bash. But on the bigger scale, this doesn't change a bit.

> You do make good arguments for JS. A large part comes from the fact that you already spent so much effort on it though, when much would've also worked for any other language, including bash.

When we started the migration, I had exactly *zero* experience with `actions/github-script`. I had never written a single line in it, nor did @MattSturgeon or @philiptaron have any experience reviewing it. Still, the majority of arguments was already clear back then. I believe the learning was not hard, on the contrary. All the :facepalm: moments we had and still have are from GitHub Actions in general, not from using JavaScript to do it. And no, this would have not worked for Bash.

I'd like to encourage you and just try it. I'm sure you will eventually be convinced that this is much better.
