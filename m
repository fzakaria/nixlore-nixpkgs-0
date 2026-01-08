From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 06:34:53 +0000
Message-ID: <477800.rc2671060111@nixpkgs.nixlore.dev>
In-Reply-To: <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.patch.3408d1a4a96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2671060111
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -745,6 +768,25 @@ in
> [...]
> +      with subtest("switch inhibitors"):
> +          # Start without any inhibitors
> +          switch_to_specialisation("${otherSystem}", "inhibitor0", action="switch")
> +          # Check that we can switch into a generation with inhibitors from one that doesn't have any
> +          switch_to_specialisation("${otherSystem}", "inhibitor1", action="switch")
> +          # Check that we cannot switch into a generation that has a different value for an existing inhibitor
> +          out = switch_to_specialisation("${otherSystem}", "inhibitor2", action="switch", fail=True)
> +          print(out)

```suggestion
```
