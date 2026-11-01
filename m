From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: add instructions for what to do if vulnerability isn't patched
Date: Sun, 01 Nov 2026 09:07:26 +0000
Message-ID: <581435.rc4435005181@nixpkgs.nixlore.dev>
In-Reply-To: <581435.rc4432441944@nixpkgs.nixlore.dev>
References: <581435@nixpkgs.nixlore.dev> <581435.rc4432441944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581435#discussion_r4435005181
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1325,10 +1325,14 @@ Maintainers are encouraged to [subscribe to notifications](https://tracker.secur
> [...]
> -- Is the issue already patched (version up-to-date or patch applied manually) in Nixpkgs's `master` branch?
> +- Has the vulnerability been patched? This information will be the earliest patched version or a code patch in the CVE details;
>    - **No**:
> -    - [Submit a security fix][security-fixes];
> -    - Once the fix is merged into `master`, [submit the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests);
> -  - **Yes**: [Backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
> -- When the patch has made it into all the relevant branches (`master`, and the vulnerable releases), close the relevant issue(s).
> +    - Submit a PR adding `meta.knownVulnerabilities` for the package, and [backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).

There is the following knob to still build stuff:

https://github.com/NixOS/nixpkgs/blob/e1ee4848d43978cd389f6a16e10bd7414398e21a/pkgs/top-level/release.nix#L43-L49

But from my understanding it's still desirable to try to move stuff away from a dependency first and only then add `knownVulnerabilities`. Because for deep ankered dependencies you're otherwise breaking everyone evaluations and without a way out there isn't that much point in it.

But that's a case by case thing and should just be discussed. For leaf packages it's rather straight forward. But also there, if it's expected to be resolved rather soon you typically wouldn't add `knownVulnerabilities` for just a couple of days.

But not sure how many of the nuances should be explained here.
