From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 18:36:27 +0000
Message-ID: <458412.rc2491677580@nixpkgs.nixlore.dev>
In-Reply-To: <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2491677580
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -96,6 +96,41 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +
> +  // Caching users saves API requests when running the bot on the schedule and processing
> +  // many PRs at once. It also helps to encapsulate the special logic we need, because
> +  // actions/github doesn't support that endpoint fully, yet.
> +  const users = {}
> +  function getUser(id) {
> +    if (!users[id]) {
> +      users[id] = github.request(`GET /user/${id}`).then((resp) => resp.data)

Looking at https://github.com/octokit/request.js#rest-api-example

It seems the intended usage is:

```suggestion
      users[id] = github.request("GET /user/{id}", {id}).then((resp) => resp.data)
```

And they also support passing `method` and `url` separately, if preferred:

```js
await github.request({
  method: "GET",
  url: "/user/{id}",
  id
})
```

The upstream examples also show explicitly passing `headers.authorization`,
