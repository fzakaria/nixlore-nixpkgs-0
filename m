From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 03 Dec 2026 14:25:14 +0000
Message-ID: <552103.c7381415237@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7381415237
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I'm also setting this up on a server. Almost done and no issues so far, except an API key I've created for admin via stalwart-cli keeps disappearing after `nixos-rebuild switch` but I suspect that's user error, learning lots...
> 
> No, although my fallback admin's username is also 'admin', when I create the ApiKey via 
> ```
> stalwart-cli create ApiKey --url http://127.0.0.1:8080 --user admin@mydomain.com --field description='Bulwark' --field 'permissions={"@type":"Replace","permissions":{"authenticate":true,"actionUpdateApps":true,"sysActionCreate":true,"sysApplicationGet":true,"sysApplicationCreate":true,"sysApplicationUpdate":true,"sysApplicationDestroy":true,"sysApplicationQuery":true}}' --insecure
> ```
> I then provide the credentials of the 'normal' admin@mydomain.com user, provisioned by
> ```
>           Account = {
>             reconcile = false;
>             match = [
>               "name"
>               "domainId"
>             ];
>             objects = {
>               user-info = variant "User" {
>                 name = "admin";
>                 domainId = "#main-domain";
>                 memberGroupIds = [ "#group-admin" ];
>                 roles = variant "Admin" { };
>                 credentials = [ (variant "Password" { secret = "xxxxxxxxxxx"; }) ];
>               };
>               group-admin = variant "Group" {
>                 name = "admins";
>                 domainId = "#main-domain";
>                 description = "Administrators";
>                 roles = variant "Default" { };
>                 aliases = [
>                   {
>                     enable = true;
>                     name = "postmaster";
>                     domainId = "#main-domain";
>                   }
>                 ];
>               };
>             };
>           };
> ```
> so I assume it's using the right one.

afaict what's happening here is that stalwart-cli upserts don't delete *objects* they dont reference, but do overwrite fields like lists. this would require an upstream change, unfortunately
