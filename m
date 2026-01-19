From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Mon, 19 Jan 2026 07:22:27 +0000
Message-ID: <481172.rc2703518107@nixpkgs.nixlore.dev>
In-Reply-To: <481172.rc2702035458@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.rc2702035458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2703518107
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "selfci";
> +  version = "0-unstable-2026-01-17";
> +
> +  src = fetchgit {
> +    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";

> Why aren't there more of these "wrappers" among the nodes seeding the repo though? Is that just not how it works?

Well, git uses centralized URL, but what your comment made me realize, that any public node can serve the same URL, the same way my does. So e.g.

So my instance is:

* https://app.radicle.xyz/nodes/radicle.dpc.pw/rad:z2tDzYbAXxTQEKTGFVwiJPajkbeDU

But here is a public node hosted by Radicle team:

* https://app.radicle.xyz/nodes/iris.radicle.xyz/rad%3Az2tDzYbAXxTQEKTGFVwiJPajkbeDU

will show in "Clone -> Git":

```
git clone https://iris.radicle.xyz/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git selfci
```

I suspect their node might be a bit more capable and taken care of.

And it seems `fetchGit` can do `urls`, so actually we could have redundancy.
