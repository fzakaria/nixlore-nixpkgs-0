From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: use pname and version instead of name
Date: Fri, 23 Jan 2026 04:07:57 +0000
Message-ID: <481716.rc2719508341@nixpkgs.nixlore.dev>
In-Reply-To: <481716.patch.b0fdb2e32a74@nixpkgs.nixlore.dev>
References: <481716@nixpkgs.nixlore.dev> <481716.patch.b0fdb2e32a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481716#discussion_r2719508341
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -80,11 +80,12 @@
>  }:
>  
>  let
> -  drvName = "android-studio-${channel}-${version}";
> +  pname = "android-studio-${channel}";

I think this is wrong. (yes, to the surprise of everyone I wasn't just approving these PRs arbitrarily)

`default.nix` already implements `pname`, which is found in the function header. Having this here is unnecessary.

If anything, `name` and `drvName` should be removed and `pname` can be inherited alongside `version`.

But to be fair I am pretty unfamiliar with this builder. Feel free to dismiss this review if I'm in the wrong.
