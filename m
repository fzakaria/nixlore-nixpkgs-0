From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 16:32:49 +0000
Message-ID: <450864.rc2452673490@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452673490
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
> @@ -0,0 +1,78 @@
> [...]
> +    function makeUserSet(users) {
> +      return (
> +        users
> +          .sort((user1, user2) => (user1.login > user2.login ? 1 : -1))
> +          // biome-ignore lint/performance/noAccumulatingSpread: We don't care about time complexity
> +          .reduce((acc, user) => ({ ...acc, [user.login]: user.id }), {})
> +      )
> +    }

https://biomejs.dev/linter/rules/no-accumulating-spread/

https://www.tumblr.com/accidentallyquadratic

I don't really have a problem with this, but I am glad to see the lint notice because yes, quadratic complexity isn't the best.

Here's a sketched out version that avoids the warning. Note, I did not test this, just let the fingers fly.

```javascript
/// Turn an Array of users into an Object, mapping user.login -> user.id
function makeUserSet(users) {
  // Sort in-place and build result by mutation
  users.sort((a, b) => (a.login > b.login ? 1 : -1));

  return users.reduce((acc, user) => {
    acc[user.login] = user.id;
    return acc;
  }, {});
}
```
