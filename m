From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: add instructions for what to do if vulnerability isn't patched
Date: Sun, 01 Nov 2026 03:35:57 +0000
Message-ID: <581435.rc4434274415@nixpkgs.nixlore.dev>
In-Reply-To: <581435.rc4432441944@nixpkgs.nixlore.dev>
References: <581435@nixpkgs.nixlore.dev> <581435.rc4432441944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581435#discussion_r4434274415
X-GitHub-Login: jfly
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

Interesting. Is this nuance documented anywhere? It doesn't seem desirable to me: I certainly would have expected us to always put known vulnerabilities in... `meta.knownVulnerabilities`.

If something is important enough (or is used by something important enough), I'm sure we could come up with some way to ensure it still gets built on hydra even if it has `meta.knowVulnerabilities`.
