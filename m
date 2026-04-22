From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Wed, 22 Apr 2026 07:08:14 +0000
Message-ID: <512256.rc3122152468@nixpkgs.nixlore.dev>
In-Reply-To: <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3122152468
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -361,6 +361,8 @@ let
>                  ${baseMsg}
>  
>                  It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                You may also be trying to define a configs value without declaring its option, or importing a module that does so.

```suggestion
                This can also occur when a `config` value is defined without a corresponding option declaration.

To resolve this, verify that:
  - The option is declared in `options', not `config'.
  - All modules that declare the option are included in `imports'.
```

A couple of suggestions on the new text:

- Typo: "a configs value"
- Rhetorical questions ("Are you sure you have…?") doesn't guide the user toward the fix. Error messages are more helpful when they state what to check rather than ask the reader to reflect. They might not even be able to, because they would need to fully understand the module system yet and just copied things around.
