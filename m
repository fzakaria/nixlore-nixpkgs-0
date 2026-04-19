From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sun, 19 Apr 2026 11:12:50 +0000
Message-ID: <510698.rc3106728059@nixpkgs.nixlore.dev>
In-Reply-To: <510698.rc3105535788@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.rc3105535788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3106728059
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -494,6 +494,23 @@ Composed types are types that take a type as parameter. `listOf
> 
>        Displays the option as `foo.<id>` in the manual.
> 
> +`types.attrList` *`t`*
> +
> +:   An ordered list of single-attribute attribute sets, where each value is of *`t`* type.
> +    The output is always `[ { name1 = value1; } { name2 = value2; } ... ]`.

after thinking about this, returning a list is probably fine, in the specific case of process.flags we can return the attrset just via valueMeta. Other usecases could probably prefer the list representation
