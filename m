From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] empty-epsilon: fix serious-proton build by downgrading glm
Date: Sun, 02 Nov 2025 13:32:25 +0000
Message-ID: <457562.rc2484817009@nixpkgs.nixlore.dev>
In-Reply-To: <457562.rc2484048040@nixpkgs.nixlore.dev>
References: <457562@nixpkgs.nixlore.dev> <457562.rc2484048040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457562#discussion_r2484817009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
> @@ -14,7 +14,22 @@
>  }:
>  
>  let
> -  version = {
> +  glm' = glm.overrideAttrs (

I am confused about the confusion here :) The linked documentation doesn't say anything about the Python builder other than grouping `.overridePythonAttrs` in with `.overrideAttrs`. The problem is the `.overrideAttrs`. (If the wording makes it sound like it's only about Python packages we should try to fix that - IIRC https://github.com/NixOS/nixpkgs/pull/421201 started with just `.overrideAttrs` but then it was brought up that `.overridePythonAttrs` is similar.)
