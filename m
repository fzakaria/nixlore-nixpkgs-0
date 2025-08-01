From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 15:00:34 +0000
Message-ID: <429972.rc2248203405@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247684987@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247684987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2248203405
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # capability dropping, currently mostly for plugins as those get spawned as root
>      # see auditd-plugins(5)
>      "--with-libcap-ng=yes"
> +    "--libexecdir=${placeholder "bin"}/libexec"

Upstream replied, and also updated their docs. Notably: https://github.com/linux-audit/audit-userspace?tab=readme-ov-file#starting-and-stopping-the-daemon

So the start/stop legacy scripts are relevant for compliance reasons in some scenarios, in which case moving them to `$bin` output is reasonable enough, at the very least as an interim solution. I'd still be happy to disable them, so `moveToOutput libexec REMOVE` (and later the configure flag) is entirely fair, but i won't block on any of those options. Just `"--libexecdir=${placeholder "bin"}/libexec"` was hacky, but that is fixed now.
