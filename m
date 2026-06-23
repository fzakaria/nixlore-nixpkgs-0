From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 23 Jun 2026 16:14:22 +0000
Message-ID: <531298.rc3461226777@nixpkgs.nixlore.dev>
In-Reply-To: <531298.patch.76f58eeb64e4@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.patch.76f58eeb64e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3461226777
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -88,13 +86,17 @@ let
>      buildPhase = ''
>        runHook preBuild
>  
> +      rm plugin_host-3.3

Nit: I usually like to know _why_ we're doing something when reading a buildscript.

Is it worth adding an explanation in a comment?
```suggestion
      # Remove `plugin_host` to ... or because ...?
      rm plugin_host-3.3
```

Seems to come from https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4702340245, so maybe @jtojnar has a wording suggestion?
