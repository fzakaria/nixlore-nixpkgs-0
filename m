From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:24:25 +0000
Message-ID: <518902.rc3215899990@nixpkgs.nixlore.dev>
In-Reply-To: <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev> <518902.patch.59c787b34169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#discussion_r3215899990
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -60,9 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
>    gradleFlags = [ "--no-configuration-cache" ];
>  
>    postPatch = ''

This PR removes the previous workaround that stripped the rewrite-gradle plugin because it broke the `nixDownloadDeps` task injected by `fetchDeps`. If upstream still applies that plugin in 2.2.3, the build can regress at dependency-fetch time. Consider reintroducing the workaround in a non-fragile way (e.g., make the substitution conditional or non-failing), or add a brief comment here explaining why it’s no longer needed (e.g., upstream removed the plugin) backed by a successful `nix build`.
