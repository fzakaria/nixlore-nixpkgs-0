From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 23:05:29 +0000
Message-ID: <537051.rc3502313051@nixpkgs.nixlore.dev>
In-Reply-To: <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev> <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3502313051
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -190,29 +185,61 @@ let
> [...]
> +        jq '{
> +          paths: (.attrPathsDisallowedForInternalUse | map(.attrPath)),
> +          attrPathsDisallowedForInternalUse: []
> +        }' ${preEvalFile} > "$disallowedAttributesPreEvalFile"
> +
> +        startEpoch=$(date +%s)
> +
> +        # The first eval evaluates only attributes that are not disallowed for internal Nixpkgs use, ensuring that they don't depend on disallowed attributes

It's fine as is, but this flows better in my brain:


```suggestion
        # The first eval evaluates only attributes that are allowed for internal Nixpkgs use, ensuring that they don't depend on disallowed attributes
```
