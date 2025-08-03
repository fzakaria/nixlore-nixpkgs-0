From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audit: 4.1.0 -> 4.1.1, enable uring support and bash completions
Date: Sun, 03 Aug 2025 16:53:42 +0000
Message-ID: <429438.rc2250048264@nixpkgs.nixlore.dev>
In-Reply-To: <429438.patch.025afda8d8ea@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev> <429438.patch.025afda8d8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438#discussion_r2250048264
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -76,14 +73,26 @@ stdenv.mkDerivation (finalAttrs: {
>      # z/OS plugin is not useful on Linux, and pulls in an extra openldap
>      # dependency otherwise
>      "--disable-zos-remote"
> +    # remove legacy start/stop scripts to remove a bash dependency in $lib
> +    # People interested in logging auditd interactions (e.g. for compliance) can start/stop audit using `auditctl --signal`
> +    # See also https://github.com/linux-audit/audit-userspace?tab=readme-ov-file#starting-and-stopping-the-daemon

nit: I don't think this is necessarily the right spot to put this kind of information. Probably better suited for the NixOS manual.
