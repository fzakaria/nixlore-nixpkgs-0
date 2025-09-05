From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Fri, 05 Sep 2025 08:37:48 +0000
Message-ID: <439142.rc2324472135@nixpkgs.nixlore.dev>
In-Reply-To: <439142.rc2314060852@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.rc2314060852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2324472135
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -1,6 +1,6 @@
>  import ./generic.nix {
> -  version = "25.7.5.34-stable";
> -  hash = "sha256-0+e2QPsn6EZ28j3HE2TYOpJBN9jSl19Ytbvj+124viw=";
> +  version = "25.8.1.5101-lts";

I agree with @jpds that `clickhouse-lts` ought to be updated as well.

I agree with @thevar1able that the difference between the `clickhouse` and the `clickhouse-lts` packages ought to be maintained as there will be a need for this since Clickhouse fundamentally has an "LTS" release train and a "stable" release train.

The question is what the two names mean inside nixpkgs. Here's my summary of what I understand from above.

What @jpds is saying: `clickhouse` represents the `stable` code which is _not_ the latest. `clickhouse-lts` represents something else: the most recent code. That's what's encoded in https://github.com/NixOS/nixpkgs/pull/423835, specifically the docs changes.

The confusing part, and I think this is what @thevar1able is saying, is that _in general_ in Nixpkgs, `<name>` refers the most recent code. `lts`, when it shows up, is usually **the old code** -- aka, what the stable branch from Clickhouse _actually_ is.

What to do? I don't know. It's really confusing to me as an outsider.
