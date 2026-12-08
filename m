From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: 8.8.1 -> 9.0.0
Date: Tue, 08 Dec 2026 13:11:49 +0000
Message-ID: <599235.rc4841256640@nixpkgs.nixlore.dev>
In-Reply-To: <599235.patch.5947ee7d16e8@nixpkgs.nixlore.dev>
References: <599235@nixpkgs.nixlore.dev> <599235.patch.5947ee7d16e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599235#discussion_r4841256640
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -36,15 +39,21 @@ buildDotnetModule (finalAttrs: {
>    '';
>  
>    doCheck = false;
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

This is unrelated to the update, but I thought I could add the change in the same PR. I think this module was added before `versionCheckHook` existed. I believe `versionCheckHook` is kind of "standard" now, altho I didn't find any notes about `testers.testVersion` being obsolete or anything. 
I kept it as a separate commit, so we can easily drop it if reviewers think we shouldn't switch.
