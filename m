From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocq-core_9_3: init at 9.3+rc1
Date: Fri, 31 Jul 2026 07:56:43 +0000
Message-ID: <544800.rc3688936337@nixpkgs.nixlore.dev>
In-Reply-To: <544800.patch.24e6aa6736a5@nixpkgs.nixlore.dev>
References: <544800@nixpkgs.nixlore.dev> <544800.patch.24e6aa6736a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544800#discussion_r3688936337
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/aac-tactics/default.nix b/pkgs/development/coq-modules/aac-tactics/default.nix
> @@ -33,72 +33,27 @@ mkCoqDerivation {
> [...]
> -      }
> +      (case (range "9.0" "9.2") "9.0.0")
> +      (case "8.20" "8.20.0")
> +      (case "8.19" "8.19.1")
> +      (case "8.18" "8.18.0")
> +      (case "8.17" "8.17.0")
> +      (case "8.16" "8.16.0")
> +      (case "8.15" "8.15.0")

@trofi Thanks for noticing the issue! I think the actual fix would rather be this one, to keep using the version that was defined in the code before the change.

```suggestion
      (case "8.15" "8.15.1")
```
