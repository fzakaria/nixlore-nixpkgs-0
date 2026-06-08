From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack-cli-official: init at 4.2.0
Date: Mon, 08 Jun 2026 19:30:54 +0000
Message-ID: <529438.rc3375832807@nixpkgs.nixlore.dev>
In-Reply-To: <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
References: <529438@nixpkgs.nixlore.dev> <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529438#discussion_r3375832807
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack-cli-official/package.nix b/pkgs/by-name/sl/slack-cli-official/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = slack-cli-official;
> +      command = "slack version";
> +    };
> +  };

Is there a reason to not use [versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) and settings versionCheckProgramArg instead of using [testers.testVersion](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion) ?
