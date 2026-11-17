From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icalendar: 7.2.2 -> 7.3.0
Date: Tue, 17 Nov 2026 12:29:40 +0000
Message-ID: <586503.rc4599560684@nixpkgs.nixlore.dev>
In-Reply-To: <586503.patch.ce991608d03f@nixpkgs.nixlore.dev>
References: <586503@nixpkgs.nixlore.dev> <586503.patch.ce991608d03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586503#discussion_r4599560684
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
> @@ -57,11 +69,11 @@ buildPythonPackage (finalAttrs: {
>    enabledTestPaths = [ "src/icalendar" ];
>  
>    meta = {
> -    changelog = "https://github.com/collective/icalendar/blob/${finalAttrs.src.tag}/CHANGES.rst";
>      description = "Parser/generator of iCalendar files";
> -    mainProgram = "icalendar";
>      homepage = "https://github.com/collective/icalendar";
> +    changelog = "https://github.com/collective/icalendar/blob/${finalAttrs.src.tag}/CHANGES.rst";

Using `rev` is more robust because `tag` will break the changelog if we switch to an unstable version.

```suggestion
    changelog = "https://github.com/collective/icalendar/blob/${finalAttrs.src.rev}/CHANGES.rst";
```
