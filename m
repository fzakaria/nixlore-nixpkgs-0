From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:50:40 +0000
Message-ID: <506150.rc3030716733@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3030716733
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      mpm --help
> +      touch $out
> +    '';
> +
> +    version = testers.testVersion {
> +      command = "mpm --version";
> +      package = finalAttrs.finalPackage;
> +      version = "MATLAB Package Manager 2026.3 (maca64)"; # or whatever format mpm actually outputs

`passthru.tests.version` hard-codes a full output string, and the inline comment suggests it may not match the real output. This is brittle and also diverges from the derivation `version` (2026.03 vs 2026.3), so the test and download URL can drift independently. Prefer deriving the expected version substring from `finalAttrs.version` (or introducing a separate `downloadVersion`/`version` split) and remove the “whatever format” comment once the actual output is confirmed.
```suggestion
      version = "MATLAB Package Manager ${lib.replaceStrings [ ".0" ] [ "." ] finalAttrs.version} (maca64)";
```
