From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 03 Oct 2026 21:41:51 +0000
Message-ID: <534652.rc4174977544@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4174977544
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.ts b/ci/github-script/stale-conflict.ts
> @@ -0,0 +1,228 @@
> [...]
> +          issue_number: item.number,
> +          name,
> +        })
> +      }
> +    } catch (e) {
> +      if (present || errorStatus(e) !== 404) {
> +        core.error(
> +          `#${item.number} - stale-conflict: label '${name}' update failed: ${errorMessage(e)}`,

Maybe log other errors as well? Not only those that satisfy `present || errorStatus(e) !== 404`

And you definitely should re-throw the errors; we don't want to post nudge comments in a loop if setting a label fails for some reason.
