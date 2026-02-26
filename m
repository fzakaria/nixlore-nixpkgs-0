From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Thu, 26 Feb 2026 18:34:14 +0000
Message-ID: <473544.rc2860678165@nixpkgs.nixlore.dev>
In-Reply-To: <473544.patch.607216fa1635@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.patch.607216fa1635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2860678165
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyctl/set-commit.patch b/pkgs/by-name/fl/flyctl/set-commit.patch
> @@ -0,0 +1,24 @@
> [...]
> + 		panic(err)
> +@@ -117,6 +120,9 @@ func UserAgent() string {
> + }
> + 
> + func Commit() string {
> ++	if commit != "" {
> ++		return commit
> ++	}

I would avoid the conditional and the variable. For patches that are not meant to be upstreamed it's good to keep them as simple as possible to avoid conflicts. Just substitute `@commit@` instead of searching for a variable.
```suggestion
+	return "@commit@"
```
