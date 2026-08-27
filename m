From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Thu, 27 Aug 2026 04:13:52 +0000
Message-ID: <519015.rc3868662425@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3868662425
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/modular-services.section.md b/doc/modules/modular-services.section.md
> @@ -0,0 +1,108 @@
> [...]
> +{
> +  system.services.my-service-instance = {
> +    imports = [ pkgs.some-application.services.some-service-module ];
> +    foo.settings = {
> +      # ...
> +    };
> +  };
> +}

This is so beginner users don't get confused and it is valid syntax.

```suggestion
{ pkgs, ...}: 
{
  system.services.my-service-instance = {
    imports = [ pkgs.some-application.services.some-service-module ];
    foo.settings = {
      # ...
    };
  };
}
```
