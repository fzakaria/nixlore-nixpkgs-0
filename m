From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 03:38:51 +0000
Message-ID: <558216.rc3891542651@nixpkgs.nixlore.dev>
In-Reply-To: <558216.patch.f896ced67104@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.patch.f896ced67104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3891542651
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -69,6 +70,7 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [
>      bun
>      writableTmpDirAsHomeHook
> +    installAgentSkills

Overriding `pname` now breaks Hunk’s install check: the hook uses `$pname`, but Hunk looks under `share/skills/hunk`. Please use one stable name for both.
