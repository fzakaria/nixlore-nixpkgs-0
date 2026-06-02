From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sambaFull: fix samba-tool missing cryptography module
Date: Tue, 02 Jun 2026 09:14:16 +0000
Message-ID: <522031.rc3340037130@nixpkgs.nixlore.dev>
In-Reply-To: <522031.patch.a59124a4b0d5@nixpkgs.nixlore.dev>
References: <522031@nixpkgs.nixlore.dev> <522031.patch.a59124a4b0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522031#discussion_r3340037130
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -342,6 +343,12 @@ stdenv.mkDerivation (finalAttrs: {
>        command = "${finalAttrs.finalPackage}/bin/smbd -V";
>        package = finalAttrs.finalPackage;
>      };
> +  }
> +  // lib.optionalAttrs enableDomainController {
> +    versionSambaTool = testers.testVersion {
> +      command = "${finalAttrs.finalPackage}/bin/samba-tool --version";

I know this is not the situation of things in the `smbd` version test, but it'd be nice to inject good habits at least now:

```suggestion
      command = "${lib.getExe' finalAttrs.finalPackage "samba-tool"} --version";
```
