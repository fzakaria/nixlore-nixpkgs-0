From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Tue, 01 Sep 2026 11:07:25 +0000
Message-ID: <553326.rc3903480234@nixpkgs.nixlore.dev>
In-Reply-To: <553326.rc3792242840@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.rc3792242840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3903480234
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenv,
> +  makeSetupHook,
> +  patchelf,
> +}:
> +makeSetupHook
> +  {
> +    name = "shared-libs-hook";
> +    propagatedBuildInputs = [ patchelf ];

(though I just noticed I should probably just use `writeScript`, that might not have these restrictions. Will change it, but still keep using the substitutions).

edit: saw your comment below, moving them to files
